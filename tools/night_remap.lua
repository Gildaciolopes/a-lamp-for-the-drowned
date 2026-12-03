-- One-off night palette change of 2026-12-03 (art bible change log): night sand becomes lighter
-- than night grass and foliage keeps a dark green at night. Pure 1:1 recolour: a night pixel
-- changes only when the day pixel at the same place and its current night colour match a rule.
-- Run: aseprite -b --script tools/night_remap.lua
local B = "design/art/bible/"
local function c(hex)
  return app.pixelColor.rgba(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16), 255)
end
-- { day colour, current night colour, new night colour }
local RULES = {
  { c("d6bc8e"), c("2a3652"), c("555a70") }, -- sand
  { c("a0805a"), c("1b2438"), c("3e4f6e") }, -- wet sand
  { c("6a5040"), c("0e1424"), c("2a3652") }, -- shadow on sand (bank)
  { c("6a5040"), c("1b2438"), c("2a3652") }, -- shadow on sand (pier)
  { c("3d4a3a"), c("2a3652"), c("2b3a2f") }, -- foliage base
}
-- { file, day x, day y, w, h, night x, night y }
local JOBS = {
  { "edge-shore", 0, 0, 48, 48, 50, 0 },
  { "edge-shore-inner", 0, 0, 64, 64, 66, 0 },
  { "edge-shore-pier", 0, 0, 96, 32, 98, 0 },
  { "edge-grass", 0, 0, 48, 48, 50, 0 },
  { "edge-grass-inner", 0, 0, 64, 64, 66, 0 },
  { "pier", 0, 0, 50, 48, 54, 0 },
  { "island-props", 0, 0, 100, 26, 0, 28 },
  { "island-props-b", 0, 0, 40, 24, 0, 26 },
  { "island-tree", 0, 0, 32, 34, 34, 0 },
}
for _, j in ipairs(JOBS) do
  local spr = app.open(B .. j[1] .. ".aseprite")
  assert(spr.colorMode == ColorMode.RGB and #spr.cels == 1, j[1])
  local cel = spr.cels[1]
  local img = cel.image:clone()
  local ox, oy = cel.position.x, cel.position.y
  local n = 0
  for y = 0, j[5] - 1 do
    for x = 0, j[4] - 1 do
      local d = img:getPixel(j[2] + x - ox, j[3] + y - oy)
      local nx, ny = j[6] + x - ox, j[7] + y - oy
      local cur = img:getPixel(nx, ny)
      for _, r in ipairs(RULES) do
        if d == r[1] and cur == r[2] then
          img:drawPixel(nx, ny, r[3])
          n = n + 1
        end
      end
    end
  end
  cel.image = img
  spr:saveAs(B .. j[1] .. ".aseprite")
  print(j[1], n)
  spr:close()
end
