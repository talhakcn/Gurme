import { and, desc, eq, gt, lt, ne, sql } from "drizzle-orm";
import type { NodePgDatabase } from "drizzle-orm/node-postgres";
import { GEO_CACHE_DAYS, geoCacheTable, placesUsageTable } from "@workspace/db/schema";
import type { GeoBias } from "./google-places";
import type { GeoStore } from "./search-service";
import { GLOBAL_SUBJECT, type BudgetStore } from "./places-budget";

type Db = NodePgDatabase<Record<string, unknown>>;

/** Hak düşülemezse işlemi geri almak için. */
class Full extends Error {
  constructor(readonly scope: "user" | "global") {
    super(scope);
  }
}

/**
 * Sayaçlar Postgres'te. Kullanıcı payı ve ortak sayaç tek işlemde artar;
 * her artış "sınırın altındaysa" koşuluyla yapıldığından eşzamanlı istekler
 * sınırı aşamaz.
 */
export function createPgBudgetStore(db: Db): BudgetStore {
  const t = placesUsageTable;
  return {
    async consume(budget, day, user, limit, userLimit) {
      try {
        await db.transaction(async (tx) => {
          const bump = async (subject: string, max: number) => {
            if (max < 1) return false;
            const rows = await tx
              .insert(t)
              .values({ budget, day, subject, used: 1 })
              .onConflictDoUpdate({
                target: [t.budget, t.day, t.subject],
                set: { used: sql`${t.used} + 1` },
                setWhere: sql`${t.used} < ${max}`,
              })
              .returning({ used: t.used });
            return rows.length > 0;
          };
          if (user && Number.isFinite(userLimit) && !(await bump(user, userLimit))) throw new Full("user");
          if (user && !Number.isFinite(userLimit)) await bump(user, Number.MAX_SAFE_INTEGER);
          if (!(await bump(GLOBAL_SUBJECT, limit))) throw new Full("global");
        });
        return null;
      } catch (err) {
        if (err instanceof Full) return err.scope;
        throw err;
      }
    },

    async usage(budget, day, top) {
      const [all] = await db
        .select({ used: t.used })
        .from(t)
        .where(and(eq(t.budget, budget), eq(t.day, day), eq(t.subject, GLOBAL_SUBJECT)));
      const users = await db
        .select({ userId: t.subject, used: t.used })
        .from(t)
        .where(and(eq(t.budget, budget), eq(t.day, day), ne(t.subject, GLOBAL_SUBJECT)))
        .orderBy(desc(t.used))
        .limit(top);
      return { used: all?.used ?? 0, topUsers: users };
    },
  };
}

const DAY_MS = 24 * 60 * 60 * 1000;

/**
 * Konum önbelleği Postgres'te: yayında kaybolmaz. 30 günden eski satır
 * okunmaz; günde bir silinir (Google koşulu).
 */
export function createPgGeoStore(db: Db, now: () => number = Date.now): GeoStore {
  const t = geoCacheTable;
  let lastPrune = 0;
  const cutoff = () => new Date(now() - GEO_CACHE_DAYS * DAY_MS);
  return {
    async get(key) {
      const [row] = await db
        .select({ lat: t.lat, lng: t.lng, radiusKm: t.radiusKm })
        .from(t)
        .where(and(eq(t.key, key), gt(t.createdAt, cutoff())));
      return row ?? null;
    },
    async set(key, bias: GeoBias) {
      const createdAt = new Date(now());
      await db
        .insert(t)
        .values({ key, ...bias, createdAt })
        .onConflictDoUpdate({ target: t.key, set: { ...bias, createdAt } });
      if (now() - lastPrune > DAY_MS) {
        lastPrune = now();
        await db.delete(t).where(lt(t.createdAt, cutoff()));
      }
    },
  };
}
