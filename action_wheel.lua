local parts = require("parts")

local mainPage = action_wheel:newPage()
parts.Parts.setMainPage(mainPage)

function initWheel()
    action_wheel:setPage(mainPage)
end

-- TODO
-- normal
-- noir/blanc, sans ombres
-- quelque chose dans le style d'Aurora Rosalina, en blanc + portail end
-- mecha/cyborg
-- 
local styles = mainPage:newAction()
    :title("Styles")
    :item("minecraft:glowstone_dust")

-- TODO
-- elfe ? humain⋅e avec oreilles pointues
-- oreilles de chat, masque les oreilles humaines ? ou pas, ça serait marrant
-- poney
-- différents animaux/mobs de MC, au moins creeper, villageois, zombie
-- tbh / yipeeee
local forms = mainPage:newAction()
    :title("Forms")
    :item("minecraft:axolotl_spawn_egg")

-- TODO
-- DAB
-- danse club penguin
-- tenna dance
-- t-pose
-- rickroll (+ musique ?)
local emotes = mainPage:newAction()
    :title("Emotes")
    :item("minecraft:nether_star")

local partsAction = mainPage:newAction()
    :title("Parts")
    :item("minecraft:player_head")
    :onLeftClick(function ()
        action_wheel:setPage(parts.Parts.mainActionPage)        
    end)

return initWheel