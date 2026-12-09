# Working in this repo

- The repo root is the mod folder (`mod.toml`, `init.lua`, `lib/`). `make install` links it into the client's mods
  folder as `skin-vanadiel`, so an edit is live after `/lua reload skin-vanadiel` in game; tell the user when one
  is needed.
- **No game art goes in this repo, ever.** The mod only names the game's pieces (`lib/look.lua`); the client reads
  them from the player's own files. Pictures of the game's art (a `ui-dump`, a `modern-shot` of this skin) stay out
  of git too: `build/` is ignored for that.
- `make check` before handing over: Lua syntax and stray globals on every Lua file, `tools/check.py` on `mod.toml`,
  then the tests. The host's Lua may be 5.5; the client runs 5.4: avoid 5.5-only syntax.
- The look is data in `lib/look.lua` (Lua's own names only), tested in `test/test_lib.lua`; `init.lua` is the glue
  to the client's API, and `test/test_init.lua` runs it against stand-ins that refuse the game's art until the
  test says the game is in (as the client does before login).
- Which piece is which: `vana-client ui-dump --id 39542 --out <folder>` writes the in-game menus' sprite libraries
  with a listing (`--id 14` to `21` are the window styles). `../vana-client/crates/vana-client/src/client/gauge.rs`
  and `render/ui.rs` (`push_frame`) are where the client itself draws the gauges and frames from those pieces.
- When the README or a comment says how the game draws something, it must be what the client's code or the
  workspace's decompile (`../vana-client-workspace/disasm/`) shows, not a guess. The tints and colours here are
  ours and say so.
- The calls this mod needs are not upstream yet (README, "What it needs"); the workspace handoff
  `../vana-client-workspace/handoffs/2026-11-27-modern-ui-skin.md` tracks the branches.
- Seen in game by the user on macOS (2026-12-09: the frames, the grounds, the folding edge panels). Not seen on
  Linux or at other display scales; say so until the user has.
- The sibling skins (`../vana-client-skin-mobile`, `../vana-client-skin-compact`) share this layout: keep the
  Makefile, `tools/check.py`, `tools/check-globals.sh` and `test/run.lua` in step.
