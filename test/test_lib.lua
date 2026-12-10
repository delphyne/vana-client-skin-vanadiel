-- lib/look.lua: the look as data.
local T = require("test.t")
local look = require("lib.look")

return {
  ["the window style is the player's unless the setting names one of the eight"] = function()
    T.equal(look.style("Yours"), true)
    T.equal(look.style("3"), 3)
    T.equal(look.style("8"), 8)
    T.equal(look.style("9"), true)
    T.equal(look.style("2.5"), true)
    T.equal(look.style(nil), true)
  end,

  ["the ground is a dark blue gradient, or the style's own"] = function()
    local top, bottom = look.ground("Deep Blue")
    T.equal({ #top, #bottom }, { 4, 4 })
    assert(top[3] < bottom[3], "darker at the top")
    T.equal({ look.ground("The Style's Own") }, {})
    T.equal({ look.ground(nil) }, {})
  end,

  ["every bar has a trough and a tinted fill from the game's windowps"] = function()
    local g = look.gauges()
    local n = 0
    for name, sprite in pairs(g) do
      T.equal(sprite.game, "menu    windowps")
      if name:find("_full$") then
        T.equal(sprite.index, 97)
        T.equal(#sprite.tint, 3)
        for _, v in ipairs(sprite.tint) do assert(v >= 0 and v <= 4, name) end
      else
        T.equal(sprite.index, 38)
        T.equal(#sprite.slice, 4)
      end
      n = n + 1
    end
    T.equal(n, 12)
    T.equal(g["gauges/hp_full"].tint, { 1, 1, 1 })
  end,

  ["no sizes: a look sets no metrics, and a font is one of the client's five slots"] = function()
    T.equal(look.metrics, nil)
    local slots = { body = true, strong = true, label = true, name = true, mono = true }
    for slot, path in pairs(look.fonts) do assert(slots[slot] and type(path) == "string", slot) end
  end,
}
