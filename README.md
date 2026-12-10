# Vana'diel Skin for vana-client

> **Needs the fork: this mod does not work with upstream vana-client.** It uses skin calls that [lenonk/vana-client](https://github.com/lenonk/vana-client)
> does not have yet. They are in the fork [delphyne/vana-client](https://github.com/delphyne/vana-client), on its `integration` branch. On an upstream client the mod
> loads, writes one warning to the client's log and changes nothing. See "What it needs".

Dresses [vana-client](https://github.com/lenonk/vana-client)'s modern interface in the game's own art: the
panels take one of the game's eight window styles for their frame, the bars take the game's gauge art, and the
colours move toward the retail menus (white text on deep blue, pale gold titles). It is a look only: it sets no sizes of text or rows and no layout (the Mobile and Compact skins do, and go with it). Every
feature of the modern interface stays: the docking, the modes, the chat tabs, the timers.

None of the game's art is in this mod. The client reads it from your own game files when the mod asks for it, so
nothing is redistributed. It is a skin and nothing else: unloading it gives the client's own look back, and it
sends nothing anywhere.

## What it needs

Skin calls that upstream vana-client does not have yet: `ui.skin.style`, `ui.skin.metric`, and the `game` sources
of `ui.skin.frame` and `ui.skin.sprite` with `tint` and `slice`. They are on branches of the fork
`delphyne/vana-client` (`modern-skin-styles`, `modern-skin-metrics`, `modern-skin-game-art`,
`modern-skin-game-tint`), and `ui.skin.frame`'s `ground` (`modern-skin-game-ground`), without which the windows
are filled with the style's background colours and not its texture. On a client without them the mod changes nothing and writes one warning to the client's
log.

## Installing

`make install` links this folder into the client's mods folder as `skin-vanadiel`. Then, in the client: Config >
Settings > Mods, switch on Vana'diel Skin and allow its one permission (`ui.native`, which is what lets a mod
change the interface's look). `make uninstall` removes the link.

The colours apply as soon as the mod loads. The frames and gauges appear once a character is in the game,
which is when the client has the game's art loaded.

## Settings

| Setting | Default | What it does |
| --- | --- | --- |
| Window Style | Yours | Which of the game's eight window styles frames the panels. Yours is the one chosen in the game's own Config. |
| Window Ground | The Style's Own | The Style's Own fills the windows with the window style's background texture, as the game draws it. Deep Blue is a plain dark blue that text reads well on, under any style's border. |
| The Game's Gauges | on | The HP, MP, TP and other bars in the game's bar art. Off, they stay the modern interface's. |

A change takes effect at once.

## How close it is to the game

- **The frames** are the style's own pieces, placed as the game places them and drawn at the size the classic
  interface draws them, whatever the modern interface's size setting. Most styles' lines fade toward the corners
  and are faint down the sides, and they are so here. The game blends the border's pieces into what is under them
  and tints them with the window's colour; the modern interface draws them with plain transparency and no tint, so
  the lines do not look quite as they do in a retail window.
- **The grounds** are the style's background texture, repeated and shaded from top to bottom as the style has it.
  The game's files make most styles' backgrounds see-through; here the ground is solid and the client's Panel
  Opacity setting says how see-through the windows are. The folding panels at the screen's edges have the same
  frame and ground.
- **The gauges** are the game's one trough and one fill. The game colours the one fill by the tint it draws it
  with. The tints here (`lib/look.lua`) were chosen by eye to give a red, a yellow and a blue under the modern
  interface's blending; they are not the game's tint values.
- **The colours** were chosen by eye to sit with the art. They were not measured from the game.
- **The typefaces** are this skin's to set (`look.fonts` in `lib/look.lua`, the client's five font slots), but none is chosen yet, so the client's own faces stay.

## Not done, and not seen

- Seen in game on macOS only (2026-12-09), not on Linux or at other display scales. `make shot` draws pictures
  without the game (it needs a vana-client built from a branch with `modern-shot --skin` and the game's files on
  this machine); they draw the game's art at the modern interface's pixel, not the classic one's.
- A retail window with no modern counterpart (a shop's quantity prompt) has the style's border over its background
  colours, not its texture.
- The text is the client's typefaces, not the game's bitmap font.
- Icons (jobs, status effects, menu icons), the pointer and the cursor are the modern interface's own.
- Buttons, text fields and tabs are the modern interface's own.

## Licence

BSD 3-clause; see `LICENSE`. The licence covers this mod's code; the game's art is not part of it.
