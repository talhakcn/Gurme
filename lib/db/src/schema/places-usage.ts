import { date, doublePrecision, integer, pgTable, primaryKey, text, timestamp, index } from "drizzle-orm/pg-core";

/**
 * Google'a giden isteklerin günlük sayaçları. Her sayaçta (`places`,
 * `photos`, `autocomplete`) bir ortak satır (`subject` boş) ve kullanıcı
 * başına bir satır vardır. Bellekte değil burada durduğu için yayında ve
 * yeniden başlamada sıfırlanmaz; birden çok sunucu örneği aynı sayacı kullanır.
 */
export const placesUsageTable = pgTable(
  "places_usage",
  {
    budget: text("budget").notNull(),
    day: date("day").notNull(),
    subject: text("subject").notNull(),
    used: integer("used").notNull().default(0),
  },
  (table) => [primaryKey({ columns: [table.budget, table.day, table.subject] })],
);

/**
 * Semt ve şehirlerin konumu (merkez ve yarıçap). Google koşulları enlem ve
 * boylamın en çok 30 gün saklanmasına izin verir; daha eski satırlar
 * okunmaz ve günde bir silinir (`GEO_CACHE_DAYS`).
 */
export const geoCacheTable = pgTable(
  "geo_cache",
  {
    key: text("key").primaryKey(),
    lat: doublePrecision("lat").notNull(),
    lng: doublePrecision("lng").notNull(),
    radiusKm: doublePrecision("radius_km").notNull(),
    createdAt: timestamp("created_at", { withTimezone: true }).notNull().defaultNow(),
  },
  (table) => [index("geo_cache_created_idx").on(table.createdAt)],
);

export const GEO_CACHE_DAYS = 30;
