-- Vana'diel Skin: the modern interface in the game's own window frames and gauges, set through ui.skin while the
-- mod is loaded. The art is read by the client from the player's game files; unloading the mod gives the client's
-- own look back.
local look = require("lib.look")

-- What does not need the game's files: colours, styles, typefaces. No sizes: this skin is a look, and the sizes
-- of text and rows are a layout skin's or the client's own.
local function plain()
  ui.skin.reset()
  ui.skin.style("rows", "hairline")
  for name, colour in pairs(look.colours) do ui.skin.colour(name, colour) end
  if ui.skin.font then
    for slot, path in pairs(look.fonts) do ui.skin.font(slot, path) end
  end
end

-- The game's art. It is there once a character is in the game; before that the client refuses, and the look
-- stays plain until `login`.
local function art()
  local top, bottom = look.ground(settings.get("ground"))
  local style = look.style(settings.get("window"))
  -- With no colours given the windows are filled with the style's own background, its texture repeated as the game
  -- lays it (`ground`; a client without it fills them with the background's colours).
  for _, frame in ipairs(look.frames) do
    ui.skin.frame(frame, { game = style, top = top, bottom = bottom, ground = top == nil })
  end
  if settings.get("gauges") then
    for name, sprite in pairs(look.gauges()) do ui.skin.sprite(name, sprite) end
  end
end

local function apply()
  plain()
  local ok, err = pcall(art)
  if not ok then log.info("Vana'diel Skin: the game's art is not there yet (" .. tostring(err) .. ")") end
end

if ui.skin and ui.skin.style and ui.skin.frame then
  apply()
  events.on("login", apply)
  events.on("settings_changed", apply)
else
  log.warn("Vana'diel Skin needs a client with ui.skin.style and the game-art sources; this one has neither, so nothing is changed.")
end
