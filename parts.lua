local Parts = require("libs.parts")
local legs = Parts.new("legs", false, "minecraft:leather_leggings");

legs:addModel("test", nil)

-- for key, value in pairs(Parts.list) do
--     -- log(key .. " : " .. toJson(value))
--     for k2, v2 in pairs(value) do
--         log(k2 .. " : " .. tostring(v2))
--     end
-- end

return {
    legs= legs,
    Parts = Parts
}
