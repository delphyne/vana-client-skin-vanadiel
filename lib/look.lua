-- The skin's look as plain data: no client API here, so the tests read it under plain Lua.
--
-- The art itself is the game's and is not in this mod: the client reads it from the player's game files
-- (ui.skin's `game` sources). What is here is which pieces go where, the colours around them, and the typefaces.
local look = {}

-- Palette colours by the client's names: the retail menus' white text on dark blue, pale gold for titles, and the
-- pale blue-grey of the game's window lines for the interface's own lines.
look.colours = {
  text = { 240, 240, 240 },
  muted = { 168, 176, 200 },
  gold = { 255, 236, 168 },
  bronze = { 150, 158, 208 },
  focus = { 128, 176, 255 },
  surface = { 28, 28, 84 },
  charcoal = { 8, 8, 36 },
  hp = { 255, 150, 150 },
  mp = { 240, 224, 136 },
  tp = { 136, 192, 255 },
  row_hover = { 255, 255, 255, 20 },
}

-- The typefaces by the client's font slots (body, strong, label, name, mono): a font file in this mod's folder
-- for each slot it fills. None yet: the slots are this skin's to fill, and until a face is chosen the client's own
-- stay. Sizes of text, rows and padding are not a look's (a layout skin's: Mobile, Compact).
look.fonts = {}

-- The frames that take the game's window style.
look.frames = { "window_normal", "window_focused", "window_inactive", "window_alert", "window_tooltip" }

-- The Window Style setting as ui.skin.frame's `game`: true for the player's own, else its number.
function look.style(setting)
  local n = tonumber(setting)
  if n and n >= 1 and n <= 8 and n == math.floor(n) then return n end
  return true
end

-- The Window Ground setting as a frame's top and bottom colours: none (the style's own background, which the client
-- draws when a frame gives no colours), or a dark blue gradient.
function look.ground(setting)
  if setting == "Deep Blue" then return { 14, 14, 52, 224 }, { 30, 24, 92, 224 } end
  return nil, nil
end

-- The game's bar art (client/gauge.rs in vana-client names the pieces): one trough and one fill for every bar, in
-- the in-game menus' "windowps" library. The game colours the one fill by the tint it draws it with; the tints
-- here were chosen by eye to give a red, a yellow and a blue under the modern interface's plain blending, and are
-- not the game's own tint words.
local LIB = "menu    windowps"
local TROUGH, FILL = 38, 97
local TINT = {
  hp = { 1, 1, 1 },
  mp = { 1.2, 2.6, 0.6 },
  tp = { 0.3, 1.6, 3.2 },
  cast = { 0.9, 1.2, 2.6 },
  experience = { 1.0, 1.4, 2.4 },
  recast = { 0.9, 2.2, 2.2 },
}
-- The trough is 72 pixels long with caps of 4; a bar sprite is laid out 192 logical pixels long, so a cap is
-- 4 * 192 / 72 of them.
local CAP = 4 * 192 / 72

-- The bar sprites by the client's names: { game, index, tint, slice }.
function look.gauges()
  local out = {}
  for kind, tint in pairs(TINT) do
    out["gauges/" .. kind .. "_empty"] = { game = LIB, index = TROUGH, slice = { CAP, 0, CAP, 0 } }
    out["gauges/" .. kind .. "_full"] = { game = LIB, index = FILL, tint = tint }
  end
  return out
end

return look
