import { AsyncLocalStorage } from "node:async_hooks";
import { istanbulDay } from "../auth/quota";

/**
 * Google Places'e günde gönderilebilecek en fazla istek. Google konsolunda
 * deneme hesabında kota düzenlenemediği için fatura koruması sunucuda.
 * `PLACES_DAILY_LIMIT` ile değiştirilir.
 *
 * Sayaç Postgres'te durur (`places_usage`); yayında sıfırlanmaz ve
 * birden çok sunucu örneği aynı sayacı paylaşır.
 */
export const DEFAULT_PLACES_DAILY_LIMIT = 100;

/**
 * Tek bir kullanıcının ortak sayaçtan günde harcayabileceği en fazla istek.
 * Böylece tek hesap ortak sınırı bitirip aramayı herkes için durduramaz.
 * `PLACES_USER_DAILY_LIMIT` ile değiştirilir.
 */
export const DEFAULT_PLACES_USER_DAILY_LIMIT = 30;

/**
 * İsteği yapan kullanıcı; `app.ts` her isteği bunun içinde çalıştırır.
 * Google'a giden çağrılar sayaçta bu kullanıcıya yazılır.
 */
export const budgetUser = new AsyncLocalStorage<string | undefined>();

export type BudgetScope = "global" | "user";

export class PlacesBudgetExceeded extends Error {
  constructor(readonly scope: BudgetScope = "global") {
    super(
      scope === "user"
        ? "Kullanıcının günlük Google Places sınırı doldu."
        : "Google Places günlük istek sınırı doldu.",
    );
    this.name = "PlacesBudgetExceeded";
  }
}

/** Bir sayacın bugünkü kullanımı (yönetim paneli). */
export interface BudgetUsage {
  used: number;
  topUsers: Array<{ userId: string; used: number }>;
}

/**
 * Sayaçların durduğu yer. Sunucuda Postgres (`createPgBudgetStore`), böylece
 * sayaç yayında ve yeniden başlamada sıfırlanmaz ve birden çok sunucu örneği
 * aynı sayacı paylaşır. Testlerde bellek.
 */
export interface BudgetStore {
  /**
   * Bir hak düşer. Önce kullanıcının payı, sonra ortak sayaç denenir; biri
   * doluysa hiçbir sayaç değişmez ve dolan sayaç döner.
   */
  consume(
    budget: string,
    day: string,
    user: string | undefined,
    limit: number,
    userLimit: number,
  ): Promise<BudgetScope | null>;
  usage(budget: string, day: string, top: number): Promise<BudgetUsage>;
}

/** Ortak sayacın satırı; kullanıcı satırlarında kullanıcı kimliği durur. */
export const GLOBAL_SUBJECT = "";

export function createMemoryBudgetStore(): BudgetStore {
  const counts = new Map<string, number>();
  const key = (budget: string, day: string, subject: string) => `${budget}|${day}|${subject}`;
  return {
    async consume(budget, day, user, limit, userLimit) {
      const mine = user ? (counts.get(key(budget, day, user)) ?? 0) : 0;
      if (user && mine >= userLimit) return "user";
      const all = counts.get(key(budget, day, GLOBAL_SUBJECT)) ?? 0;
      if (all >= limit) return "global";
      counts.set(key(budget, day, GLOBAL_SUBJECT), all + 1);
      if (user) counts.set(key(budget, day, user), mine + 1);
      return null;
    },
    async usage(budget, day, top) {
      const prefix = `${budget}|${day}|`;
      const topUsers = [...counts.entries()]
        .filter(([k]) => k.startsWith(prefix) && k !== prefix)
        .map(([k, used]) => ({ userId: k.slice(prefix.length), used }))
        .sort((a, b) => b.used - a.used)
        .slice(0, top);
      return { used: counts.get(prefix) ?? 0, topUsers };
    },
  };
}

let sharedStore: BudgetStore = createMemoryBudgetStore();

/** Sunucu açılırken Postgres deposu verilir (bkz. `app.ts`). */
export function useBudgetStore(store: BudgetStore): void {
  sharedStore = store;
}

/** Sunucunun sayaçlarının kullandığı depo; `useBudgetStore` ile değişir. */
export const sharedBudgetStore: BudgetStore = {
  consume: (...args) => sharedStore.consume(...args),
  usage: (...args) => sharedStore.usage(...args),
};

export class PlacesBudget {
  constructor(
    readonly limit: number,
    private readonly now: () => Date = () => new Date(),
    readonly userLimit: number = Number.POSITIVE_INFINITY,
    /** Depodaki sayaç adı: `places`, `photos`, `autocomplete`. */
    readonly name: string = "places",
    /** Verilmezse yalnızca bu sayaca ait bellek deposu (testler). */
    private readonly backing: BudgetStore = createMemoryBudgetStore(),
  ) {}

  /**
   * Bir istek hakkı düşer. Gün Türkiye saatine göre. Kullanıcı [user] ya da
   * [budgetUser] ile bilinir; girişsiz istekler yalnızca ortak sayaca yazılır.
   * Hak yoksa hiçbir sayaç değişmez ve dolan sayaç döner.
   */
  check(user: string | undefined = budgetUser.getStore()): Promise<BudgetScope | null> {
    return this.backing.consume(this.name, istanbulDay(this.now()), user, this.limit, this.userLimit);
  }

  /** Bugünkü kullanım (yönetim paneli); en çok harcayanlar azalan sırayla. */
  async snapshot(top = 5): Promise<{
    day: string;
    used: number;
    limit: number;
    userLimit: number | null;
    topUsers: Array<{ userId: string; used: number }>;
  }> {
    const day = istanbulDay(this.now());
    const usage = await this.backing.usage(this.name, day, top);
    return {
      day,
      used: usage.used,
      limit: this.limit,
      userLimit: Number.isFinite(this.userLimit) ? this.userLimit : null,
      topUsers: usage.topUsers,
    };
  }

  /** Bir istek hakkı düşer; sınır doluysa `false`. */
  async take(user?: string): Promise<boolean> {
    return (await this.check(user ?? budgetUser.getStore())) === null;
  }

  /** Hak yoksa [PlacesBudgetExceeded] fırlatır. */
  async spend(): Promise<void> {
    const full = await this.check();
    if (full) throw new PlacesBudgetExceeded(full);
  }
}

/** Negatif olmayan tam sayı; geçersizse [fallback]. */
export function intFromEnv(value: string | undefined, fallback: number): number {
  const parsed = Number.parseInt(value ?? "", 10);
  return Number.isFinite(parsed) && parsed >= 0 ? parsed : fallback;
}

export function budgetFromEnv(env: NodeJS.ProcessEnv): PlacesBudget {
  return new PlacesBudget(
    intFromEnv(env.PLACES_DAILY_LIMIT, DEFAULT_PLACES_DAILY_LIMIT),
    undefined,
    intFromEnv(env.PLACES_USER_DAILY_LIMIT, DEFAULT_PLACES_USER_DAILY_LIMIT),
    "places",
    sharedBudgetStore,
  );
}

/** Arama ve otomatik tamamlamanın paylaştığı sayaç. */
export const placesBudget = budgetFromEnv(process.env);
