import { Router, type IRouter, type Request, type Response } from "express";
import { AutocompleteLocationsQueryParams } from "@workspace/api-zod";
import { logger } from "../lib/logger";
import { createAutocomplete } from "../search/autocomplete";

const router: IRouter = Router();
const GOOGLE_PLACES_API_KEY = process.env.GOOGLE_PLACES_API_KEY;
const suggest = GOOGLE_PLACES_API_KEY ? createAutocomplete(GOOGLE_PLACES_API_KEY) : null;

router.get("/autocomplete", async (req: Request, res: Response) => {
  const query = AutocompleteLocationsQueryParams.safeParse(req.query);
  if (!query.success || !suggest) {
    res.json({ suggestions: [] });
    return;
  }
  try {
    res.json({ suggestions: await suggest(query.data.input, query.data.sessionToken) });
  } catch (err) {
    logger.warn({ err }, "Autocomplete failed");
    res.json({ suggestions: [] });
  }
});

export default router;
