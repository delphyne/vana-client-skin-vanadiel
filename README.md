# Vana'diel Skin for vana-client

Dresses [vana-client](https://github.com/lenonk/vana-client)'s modern interface in the game's own art: the
panels take one of the game's eight window styles for their frame, the bars take the game's gauge art, and the
colours and sizes move toward the retail menus (white text on deep blue, pale gold titles, tighter rows). Every
feature of the modern interface stays: the docking, the modes, the chat tabs, the timers.

None of the game's art is in this mod. The client reads it from your own game files when the mod asks for it, so
nothing is redistributed. It is a skin and nothing else: unloading it gives the client's own look back, and it
sends nothing anywhere.

## What it needs

Skin calls that upstream vana-client does not have yet: `ui.skin.style`, `ui.skin.metric`, and the `game` sources
of `ui.skin.frame` and `ui.skin.sprite` with `tint` and `slice`. They are on branches of the fork
`delphyne/vana-client` (`modern-skin-styles`, `modern-skin-metrics`, `modern-skin-game-art`,
`modern-skin-game-tint`). On a client without them the mod changes nothing and writes one warning to the client's
log.

## Installing

`make install` links this folder into the client's mods folder as `skin-vanadiel`. Then, in the client: Config >
Settings > Mods, switch on Vana'diel Skin and allow its one permission (`ui.native`, which is what lets a mod
change the interface's look). `make uninstall` removes the link.

The colours and sizes apply as soon as the mod loads. The frames and gauges appear once a character is in the game,
which is when the client has the game's art loaded.

## Settings

| Setting | Default | What it does |
| --- | --- | --- |
| Window Style | Yours | Which of the game's eight window styles frames the panels. Yours is the one chosen in the game's own Config. |
| Window Ground | Deep Blue | Deep Blue fills the windows with a dark blue that text reads well on. The Style's Own uses the style's background as the game colours it, which is more see-through. |
| The Game's Gauges | on | The HP, MP, TP and other bars in the game's bar art. Off, they stay the modern interface's. |

A change takes effect at once.

## How close it is to the game

- **The frames** are the style's own pieces, placed as the game places them. A style that leaves an edge out (the
  first style has no left edge) leaves it out here too. The game blends the border's pieces into what is under them
  and tints them with the window's colour; the modern interface draws them with plain transparency and no tint, so
  the lines are a little stronger than in a retail window.
- **The gauges** are the game's one trough and one fill. The game colours the one fill by the tint it draws it
  with. The tints here (`lib/look.lua`) were chosen by eye to give a red, a yellow and a blue under the modern
  interface's blending; they are not the game's tint values.
- **The colours and sizes** were chosen by eye to sit with the art. They were not measured from the game.

## Not done, and not seen

- Nothing here has been seen in a running client. It was looked at in `modern-shot` pictures only (`make shot`,
  which needs a vana-client built from a branch with `modern-shot --skin` and the game's files on this machine).
- The text is the client's typefaces, not the game's bitmap font.
- Icons (jobs, status effects, menu icons), the pointer and the cursor are the modern interface's own.
- Buttons, text fields and tabs are the modern interface's own.

## Licence

BSD 3-clause; see `LICENSE`. The licence covers this mod's code; the game's art is not part of it.
