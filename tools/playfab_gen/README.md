# playfab_gen: GMPlayFab's generated GML

`scripts/playfab_api` (one function per PlayFab call, the `PLAYFAB_ERROR_CODE` enum) and `scripts/playfab_legacy` (older
names and request constructors) are generated. Never edit them by hand: change `gen_playfab_api.py` or
`scripts/playfab_core` (hand-written), then regenerate.

## Regenerate

```bash
git clone --depth 1 https://github.com/PlayFab/API_Specs <somewhere outside the repo>/API_Specs
python -I tools/playfab_gen/gen_playfab_api.py <somewhere>/API_Specs/Legacy/PlayFab source/playfab_gml docs
```

It writes `source/playfab_gml/scripts/playfab_api/playfab_api.gml`, `.../playfab_legacy/playfab_legacy.gml` and
`docs/GMPlayFab_reference.md`. Version 2.0.0 was made from API_Specs commit 21dd4a1 (2026-12-08). Write the commit you
used in `CHANGELOG.md`.

## Files

- `gen_playfab_api.py`: the generator. Each spec call becomes
  `playfab_<api>_<call>([request], [callback])`, which calls `__playfab_call(url, auth, required fields, is_login, name,
  ...)`. Required string, struct and array fields are checked before sending; numbers, booleans and enums are left to
  PlayFab.
- `legacy.json`: what 1.x games called (old function names, the 8 calls that took positional arguments, the 414
  request constructors), so 2.x keeps them working. Made once by `extract_legacy.py` from the 1.x `playfab_api.gml`;
  you don't need to run it again.
