import assert from "node:assert/strict";
import { describe, test } from "node:test";
import { createGooglePlacesClient } from "./google-places";
import {
  budgetFromEnv,
  budgetUser,
  createMemoryBudgetStore,
  DEFAULT_PLACES_DAILY_LIMIT,
  DEFAULT_PLACES_USER_DAILY_LIMIT,
  PlacesBudget,
  PlacesBudgetExceeded,
} from "./places-budget";

describe("PlacesBudget", () => {
  test("günlük sınırda durur, Türkiye saatiyle ertesi gün sıfırlanır", async () => {
    let now = new Date("2026-10-14T10:00:00+03:00");
    const budget = new PlacesBudget(2, () => now);
    assert.equal(await budget.take(), true);
    assert.equal(await budget.take(), true);
    assert.equal(await budget.take(), false);
    await assert.rejects(budget.spend(), PlacesBudgetExceeded);

    // UTC'de hâlâ 14 Ekim ama İstanbul'da 15 Ekim: yeni gün.
    now = new Date("2026-10-14T21:30:00Z");
    assert.equal(await budget.take(), true);
  });

  test("sınır ortam değişkeninden okunur; geçersizse varsayılan", () => {
    assert.equal(budgetFromEnv({ PLACES_DAILY_LIMIT: "250" }).limit, 250);
    assert.equal(budgetFromEnv({}).limit, DEFAULT_PLACES_DAILY_LIMIT);
    assert.equal(budgetFromEnv({ PLACES_DAILY_LIMIT: "abc" }).limit, DEFAULT_PLACES_DAILY_LIMIT);
    assert.equal(budgetFromEnv({ PLACES_DAILY_LIMIT: "0" }).limit, 0);
  });

  test("tek kullanıcı ortak sınırın yalnızca kendi payını harcar", async () => {
    const now = new Date("2026-10-14T10:00:00+03:00");
    const budget = new PlacesBudget(5, () => now, 2);
    assert.equal(await budget.take("ayse"), true);
    assert.equal(await budget.take("ayse"), true);
    assert.equal(await budget.check("ayse"), "user", "kendi payı bitti");
    assert.equal(await budget.take("mehmet"), true, "başkası etkilenmez");
    assert.equal(await budget.take("mehmet"), true);
    assert.equal(await budget.take(), true, "girişsiz istek yalnızca ortak sayaca yazılır");
    assert.equal(await budget.check("zeynep"), "global", "ortak sınır doldu");
    await assert.rejects(
      budgetUser.run("ayse", () => budget.spend()),
      (err: unknown) => err instanceof PlacesBudgetExceeded && err.scope === "user",
    );
    const snap = await budget.snapshot();
    assert.equal(snap.used, 5);
    assert.deepEqual(snap.topUsers.map((u) => u.used), [2, 2]);
  });

  test("aynı depoyu kullanan iki sunucu örneği tek sayacı paylaşır", async () => {
    const store = createMemoryBudgetStore();
    const now = () => new Date("2026-10-14T10:00:00+03:00");
    const a = new PlacesBudget(3, now, Number.POSITIVE_INFINITY, "places", store);
    const b = new PlacesBudget(3, now, Number.POSITIVE_INFINITY, "places", store);
    const photos = new PlacesBudget(3, now, Number.POSITIVE_INFINITY, "photos", store);
    assert.equal(await a.take(), true);
    assert.equal(await b.take(), true);
    assert.equal(await a.take(), true);
    assert.equal(await b.take(), false, "ortak sınır doldu");
    assert.equal(await photos.take(), true, "başka sayaç etkilenmez");
  });

  test("kullanıcı payı ortam değişkeninden okunur", () => {
    assert.equal(budgetFromEnv({ PLACES_USER_DAILY_LIMIT: "7" }).userLimit, 7);
    assert.equal(budgetFromEnv({}).userLimit, DEFAULT_PLACES_USER_DAILY_LIMIT);
  });

  test("sınır doluysa Google'a istek gitmeden hata döner", async () => {
    // Sınır 0: istek ağdan önce durdurulur (geçersiz anahtar fark etmez).
    const client = createGooglePlacesClient("gecersiz", new PlacesBudget(0));
    await assert.rejects(client.textSearch("lahmacun", null), PlacesBudgetExceeded);
    await assert.rejects(client.geocode("Moda"), PlacesBudgetExceeded);
  });
});
