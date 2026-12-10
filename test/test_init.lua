-- init.lua run against stand-ins for the client's API (in its own environment): a ui.skin that records what it is
-- given and refuses the game's art until the test says the game is in.
local T = require("test.t")

local DEFAULTS = { window = "Yours", ground = "The Style's Own", gauges = true }

local function client(opts)
  opts = opts or {}
  local c = { settings = {}, colours = {}, frames = {}, metrics = {}, sprites = {}, styles = {}, warnings = {},
    debug = {}, in_game = opts.in_game ~= false }
  for k, v in pairs(DEFAULTS) do c.settings[k] = v end
  for k, v in pairs(opts.settings or {}) do c.settings[k] = v end
  local handlers = {}
  local function need_game(v)
    if type(v) == "table" and v.game and not c.in_game then
      error("the game's UI data is not available here (only in the mod phase)")
    end
  end
  local skin = {
    reset = function() c.colours, c.frames, c.metrics, c.sprites, c.styles = {}, {}, {}, {}, {} end,
    colour = function(name, v) c.colours[name] = v end,
    frame = function(name, v)
      need_game(v)
      c.frames[name] = v
    end,
    sprite = function(name, v)
      need_game(v)
      c.sprites[name] = v
    end,
    list = function() return { metrics = { text = {}, title = {}, small = {}, pad = {}, rows = {} } } end,
  }
  if not opts.old then
    skin.style = function(what, v) c.styles[what] = v end
    skin.metric = function(name, v) c.metrics[name] = v end
  end
  local env = setmetatable({
    ui = { skin = skin },
    settings = { get = function(key)
      assert(DEFAULTS[key] ~= nil, "no setting " .. key)
      return c.settings[key]
    end },
    events = { on = function(name, fn) handlers[name] = fn end },
    log = { warn = function(text) c.warnings[#c.warnings + 1] = text end,
      debug = function(text) c.debug[#c.debug + 1] = text end,
      info = function(text) c.debug[#c.debug + 1] = text end },
  }, { __index = _G })
  assert(loadfile("init.lua", "t", env))()
  c.fire = function(name, ...) if handlers[name] then handlers[name](...) end end
  return c
end

return {
  ["in the game the frames and gauges are the game's"] = function()
    local c = client()
    T.equal(c.frames.window_normal, { game = true, ground = true })
    T.equal(c.sprites["gauges/tp_full"].index, 97)
    T.equal(c.styles, { rows = "hairline" })
    T.equal(next(c.metrics), nil)
    T.equal(#c.debug, 0)
  end,

  ["before the game's art is there the look is plain, and login brings the art"] = function()
    local c = client({ in_game = false })
    T.equal(next(c.frames), nil)
    T.equal(c.colours.text, { 240, 240, 240 })
    T.equal(#c.debug, 1)
    c.in_game = true
    c.fire("login")
    T.equal(c.frames.window_tooltip.game, true)
  end,

  ["the settings pick the style, the ground and whether the gauges change"] = function()
    local c = client({ settings = { window = "4", ground = "The Style's Own", gauges = false } })
    T.equal(c.frames.window_normal, { game = 4, ground = true })
    local blue = client({ settings = { window = "4", ground = "Deep Blue", gauges = false } })
    T.equal(blue.frames.window_normal.ground, false)
    T.equal(blue.frames.window_normal.top, { 14, 14, 52, 224 })
    T.equal(next(c.sprites), nil)
  end,

  ["a client without ui.skin.style changes nothing and says so"] = function()
    local c = client({ old = true })
    T.equal(next(c.colours), nil)
    T.equal(#c.warnings, 1)
  end,
}
