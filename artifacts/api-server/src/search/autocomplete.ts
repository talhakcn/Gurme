import axios from "axios";
import { intFromEnv, PlacesBudget, sharedBudgetStore } from "./places-budget";

/**
 * Otomatik tamamlama arama bütçesinden ayrı bir günlük sayaçla sınırlanır.
 * Google'da bir öneri isteği Text Search'ün yaklaşık on dörtte biri fiyatına
 * ve ayda 10.000'i ücretsiz; aynı sayacı paylaşınca yazarken giden istekler
 * aramaları durduruyordu. `AUTOCOMPLETE_DAILY_LIMIT` ile değiştirilir;
 * varsayılan günde 300 (aylık ücretsiz kotanın günlük payı).
 */
export const DEFAULT_AUTOCOMPLETE_DAILY_LIMIT = 300;

/** Tek kullanıcının günde alabileceği öneri. `AUTOCOMPLETE_USER_DAILY_LIMIT`. */
export const DEFAULT_AUTOCOMPLETE_USER_DAILY_LIMIT = 60;

export function autocompleteBudgetFromEnv(env: NodeJS.ProcessEnv): PlacesBudget {
  return new PlacesBudget(
    intFromEnv(env.AUTOCOMPLETE_DAILY_LIMIT, DEFAULT_AUTOCOMPLETE_DAILY_LIMIT),
    undefined,
    intFromEnv(env.AUTOCOMPLETE_USER_DAILY_LIMIT, DEFAULT_AUTOCOMPLETE_USER_DAILY_LIMIT),
    "autocomplete",
    sharedBudgetStore,
  );
}

/** Önerilerin ortak sayacı (yönetim paneli de okur). */
export const autocompleteBudget = autocompleteBudgetFromEnv(process.env);

/** Google oturum anahtarı: uygulamanın ürettiği UUID v4. */
export const SESSION_TOKEN_PATTERN =
  /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

export interface Suggestion {
  placeId: string;
  description: string;
  mainText: string;
}

/** Google'a giden tek POST; testlerde sahtesi verilir. */
export type AutocompletePost = (
  url: string,
  body: Record<string, unknown>,
  config: { headers: Record<string, string> },
) => Promise<{ data: unknown }>;

type RawSuggestions = {
  suggestions?: Array<{
    placePrediction?: {
      placeId?: string;
      text?: { text?: string };
      structuredFormat?: { mainText?: { text?: string } };
    };
  }>;
};

/**
 * Şehir ve semt önerileri. Aynı oturum anahtarıyla giden öneriler, seçilen
 * yerin konumu aynı anahtarla alınınca Google'da tek oturum sayılır
 * (bkz. `locatePlace`). Sayaç doluysa ya da Google hata verirse boş liste
 * döner; kullanıcı yazdığıyla yine arayabilir.
 */
export function createAutocomplete(
  apiKey: string,
  budget: PlacesBudget = autocompleteBudget,
  post: AutocompletePost = (url, body, config) => axios.post(url, body, { ...config, timeout: 10_000 }),
) {
  return async (input: string, sessionToken?: string): Promise<Suggestion[]> => {
    const text = input.trim();
    if (text.length < 2 || !(await budget.take())) return [];
    const body: Record<string, unknown> = { input: text, languageCode: "tr", regionCode: "TR" };
    if (sessionToken && SESSION_TOKEN_PATTERN.test(sessionToken)) body.sessionToken = sessionToken;
    const response = await post("https://places.googleapis.com/v1/places:autocomplete", body, {
      headers: {
        "X-Goog-Api-Key": apiKey,
        "X-Goog-FieldMask":
          "suggestions.placePrediction.placeId,suggestions.placePrediction.text.text,suggestions.placePrediction.structuredFormat.mainText.text",
      },
    });
    return ((response.data as RawSuggestions).suggestions ?? [])
      .map((s) => s.placePrediction)
      .filter((p) => p?.placeId)
      .slice(0, 5)
      .map((p) => ({
        placeId: p!.placeId!,
        description: p!.text?.text ?? "",
        mainText: p!.structuredFormat?.mainText?.text ?? p!.text?.text ?? "",
      }));
  };
}
