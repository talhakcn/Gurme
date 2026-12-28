// Gerçek Postgres gerektiren testler. TEST_DATABASE_URL verilmezse atlanır.
import assert from "node:assert/strict";
import { after, before, describe, test } from "node:test";
import { drizzle } from "drizzle-orm/node-postgres";
import pg from "pg";
import * as schema from "@workspace/db/schema";
import { PlacesBudget } from "./places-budget";
import { createPgBudgetStore, createPgGeoStore } from "./pg-stores";

const url = process.env.TEST_DATABASE_URL;
const skip = url ? false : "TEST_DATABASE_URL tanımlı değil";

describe("Postgres sayaçları ve konum önbelleği", { skip }, () => {
  let pool: pg.Pool;
  let db: ReturnType<typeof drizzle<typeof schema>>;

  before(async () => {
    pool = new pg.Pool({ connectionString: url });
    db = drizzle(pool, { schema });
    await pool.query("TRUNCATE places_usage, geo_cache");
  });

  after(async () => {
    await pool.end();
  });

  test("eşzamanlı isteklerde sınır aşılmaz; iki örnek tek sayacı paylaşır", async () => {
    const store = createPgBudgetStore(db);
    const now = () => new Date("2026-10-14T10:00:00+03:00");
    const a = new PlacesBudget(5, now, 3, "places", store);
    const b = new PlacesBudget(5, now, 3, "places", store);
    const results = await Promise.all(
      Array.from({ length: 12 }, (_, i) => (i % 2 ? a : b).take(i < 6 ? "ayse" : undefined)),
    );
    assert.equal(results.filter(Boolean).length, 5);
    const snap = await a.snapshot();
    assert.equal(snap.used, 5);
    assert.ok(snap.topUsers[0]!.used <= 3, "kullanıcı payı aşılmaz");
    assert.equal(snap.topUsers[0]!.userId, "ayse");
    assert.equal(await a.check("mehmet"), "global");
    const fresh = await new PlacesBudget(5, now, 3, "photos", store).take("ayse");
    assert.equal(fresh, true, "başka sayaç etkilenmez");
  });

  test("dolu kullanıcı payı ortak sayacı artırmaz", async () => {
    const store = createPgBudgetStore(db);
    const now = () => new Date("2026-10-20T10:00:00+03:00");
    const budget = new PlacesBudget(10, now, 1, "places", store);
    assert.equal(await budget.take("zeynep"), true);
    assert.equal(await budget.check("zeynep"), "user");
    assert.equal((await budget.snapshot()).used, 1);
  });

  test("konum 30 gün okunur, sonra okunmaz ve silinir", async () => {
    let now = Date.parse("2026-10-01T12:00:00Z");
    const geo = createPgGeoStore(db, () => now);
    await geo.set("pid:moda", { lat: 40.98, lng: 29.03, radiusKm: 2 });
    assert.deepEqual(await geo.get("pid:moda"), { lat: 40.98, lng: 29.03, radiusKm: 2 });
    now += 31 * 24 * 60 * 60 * 1000;
    assert.equal(await geo.get("pid:moda"), null);
    await geo.set("pid:kadikoy", { lat: 40.99, lng: 29.02, radiusKm: 3 });
    const { rows } = await pool.query("SELECT key FROM geo_cache ORDER BY key");
    assert.deepEqual(rows.map((r) => r.key), ["pid:kadikoy"], "eski satır silindi");
  });
});
