import assert from "node:assert/strict";
import { test } from "node:test";
import { createAutocomplete, type AutocompletePost } from "./autocomplete";
import { PlacesBudget } from "./places-budget";

const TOKEN = "0b6f9c2e-3a1d-4e5f-8a9b-1c2d3e4f5a6b";

function fakePost(): { post: AutocompletePost; bodies: Array<Record<string, unknown>> } {
  const bodies: Array<Record<string, unknown>> = [];
  const post: AutocompletePost = async (_url, body) => {
    bodies.push(body);
    return {
      data: {
        suggestions: [
          { placePrediction: { placeId: "p1", text: { text: "Kadıköy, İstanbul" }, structuredFormat: { mainText: { text: "Kadıköy" } } } },
          { queryPrediction: { text: { text: "kadıköy" } } },
        ],
      },
    };
  };
  return { post, bodies };
}

test("öneriler oturum anahtarıyla gider", async () => {
  const { post, bodies } = fakePost();
  const suggest = createAutocomplete("k", new PlacesBudget(10), post);
  assert.deepEqual(await suggest("Kadık", TOKEN), [
    { placeId: "p1", description: "Kadıköy, İstanbul", mainText: "Kadıköy" },
  ]);
  assert.equal(bodies[0]!.sessionToken, TOKEN);
});

test("geçersiz anahtar Google'a gönderilmez", async () => {
  const { post, bodies } = fakePost();
  await createAutocomplete("k", new PlacesBudget(10), post)("Kadık", "abc");
  assert.equal("sessionToken" in bodies[0]!, false);
});

test("kısa yazı ve dolu sayaç Google'a gitmez", async () => {
  const { post, bodies } = fakePost();
  const budget = new PlacesBudget(1);
  const suggest = createAutocomplete("k", budget, post);
  assert.deepEqual(await suggest("K"), []);
  assert.equal((await budget.snapshot()).used, 0, "kısa yazı sayaçtan düşmez");
  await suggest("Ka");
  assert.deepEqual(await suggest("Kad"), []);
  assert.equal(bodies.length, 1);
});
