local Arm = require("libs/MOARArmsAPI")  
local SwingingPhysics = require("libs/swinging_physics")
local swingOnHead = SwingingPhysics.swingOnHead
local skirtPhysics = require("libs/skirt_physics")
local rotatePosition, fixYaw = require("math_utils")
local initWheel = require("action_wheel")

--hide vanilla elytra model
vanilla_model.ELYTRA:setVisible(false)
vanilla_model.PLAYER:setVisible(false)

nameplate.ALL:setText('{"text":"ᚠ","color":"white","extra":[{"text":" Sylfare ","font":"minecraft:default"},{"text":"ᚡ"}],"font":"figura:badges"}')

--#region arms

test = Arm:newArm(1, "RIGHT", models.model.root.Body.RightArm.RightItemPivot, models.model.root.Body.RightArm, "MAINHAND")
Arm:newArm(1, "LEFT", models.model.root.Body.LeftArm.LeftItemPivot, models.model.root.Body.LeftArm, "OFFHAND")
Arm:newArm(2, "RIGHT", models.model.root.Body.RightArm2.RightItemPivot2, models.model.root.Body.RightArm2, 1)
Arm:newArm(2, "LEFT", models.model.root.Body.LeftArm2.LeftItemPivot2, models.model.root.Body.LeftArm2, 2)

models.model.root.Body.RightArm:setParentType("RIGHT_ARM")
models.model.root.Body.LeftArm:setParentType("LEFT_ARM")

-- models.model.root.Body.RightArm:setParentType("RIGHT_ARM")

--#endregion


--#region hair


local tresse1_limites = {-90, -4,-90,0,-75,75}
swingOnHead(models.model.root.Head.Hat, 0, {-2, 2, -2, 0, -2, 2})
local tresse1 = swingOnHead(models.model.root.Head.Hat.tresse1, 0, tresse1_limites, models.model.root.Head.Hat, 1)
local tresse2 = swingOnHead(models.model.root.Head.Hat.tresse1.tresse2, 0, {-90,-1,-90,0,-90,90}, models.model.root.Head.Hat.tresse1, 2 )

--#endregion


--#region skirt

skirtPhysics.new(models.model.root.Body.Skirt, 5, nil, nil, vec(0, 3.14, 0.2))

--#endregion


--#region eyes


--#endregion


-- local skirtHandler = skirtPhysics.new(models.model.root.Body.Skirt, 5)

--entity init event, used for when the avatar entity is loaded for the first time
local pig
function events.entity_init()
  --player functions goes here
  if(host:isHost()) then
    initWheel()
    
    -- pig = models:newPart("mapR", "GUI")
    --   :setParentType("HUD")
    --   :newEntity("a")
    -- :setNbt(toJson({
    --   id = "minecraft:item_frame",
    --   Item = {
    --     id = "minecraft:filled_map",
    --     count = "1",
    --     components = {
    --       ["minecraft:map_id"] = 13
    --     }
    --   },
    --   -- Invisible = 1
    -- }))
    -- -- :setNbt(toJson{id = "minecraft:pig"})
    -- :setPos(client.getWindowSize().x/-4,client.getWindowSize().y/-4,-100)
    -- -- :setPrimaryRenderType("TRANSLUCENT")
    -- :setRot(90,0,180)
    -- :setScale(10,1,10)


    models:newPart('','HUD'):newText("b"):setText("owo"):setPos(0,0,0)

    -- models.model:setPrimaryRenderType("TRANSLUCENT")
    -- models.model.root.Cape:setPrimaryRenderType("TRANSLUCENT")
    -- models.model.root.Cape:setPrimaryTexture("CAPE")
    -- models:newPart('','Hud'):newText(''):setText('meow'):setPos(-200,0,2)
  end
end

local eye_limit = 30
function events.tick()
    
    if(player:isLoaded()) then
      -- print(toJson(player:getHeldItem().tag))
      
    end
end
--render event, called every time your avatar is rendered
--it have two arguments, "delta" and "context"
--"delta" is the percentage between the last and the next tick (as a decimal value, 0.0 to 1.0)
--"context" is a string that tells from where this render event was called (the paperdoll, gui, player render, first person)
function events.tick(delta, context)
    -- pig:setPos(-(world:getTime() % client:getWindowSize().x/4), -50, 0)
  -- vanilla_model.RIGHT_ARM:setVisible(true)

  models.model.root.Body.RightArm:setVisible(true)
  local head_rot = fixYaw(vanilla_model.HEAD:getOriginRot())
  models.model.root.Head.AltEyeR:setVisible(head_rot.y < -eye_limit)
  models.model.root.Head.AltEyeL:setVisible(head_rot.y > eye_limit)
  local t = world.getTime()
  local raining = world.isOpenSky(player:getPos() + vec(0, player:getEyeHeight(), 0)) and world.getRainGradient(1) > 0.01
  local blinkSpeed = raining and 37 or 367
  local blink = (t % 5 < 2) and ((t % blinkSpeed < 3) or (t % 113 < 3))
  models.model.root.Head.ClosedEyes:setVisible(blink)
  
  -- head_rot = vanilla_model.HEAD:getOriginRot().x 
  if(head_rot.x < 0) then
    tresse1_limites[2] = -head_rot.x
  else
    tresse1_limites[2] = 0
  end
  local chestItem = player:getItem(5)
  -- if player:isGliding() then
  if chestItem ~= nil and (type(chestItem:getTag()["minecraft:glider"]) == "table") then
    local bodyYaw = fixYaw(player:getBodyYaw())
    local bodyPos = models.model.root.Body:getTruePos()


    particles:newParticle("dust_color_transition{from_color:16247178, to_color:15049994,scale:1}", player:getPos():add(bodyPos):add(rotatePosition(vec(math.random()-.5,1.4,-.3), bodyYaw)))
    -- particles:newParticle("dust_color_transition{from_color:16247178, to_color:15049994,scale:1}", player:getPos():add(vec(0,.3,0)):add(rotatePosition(vec(math.random()-.5,0,-.3), bodyYaw)))
    -- particles:newParticle("dust_color_transition{from_color:16247178, to_color:15049994,scale:1}", player:getPos():add(0,1.4,0):add(math.cos(bodyYawRad),0,math.sin(bodyYawRad)))
    -- host:setActionbar(bodyYaw)
    -- host:setActionbar(bodyPos.x)
    -- host:setActionbar(bodyPos.x .. " " .. bodyPos.y .. " " .. bodyPos.z)
  end

  if(host:isHost()) then
    -- host:setActionbar(client:getCameraPos():sub(player:getPos()):length() .. " " .. "")
  end

  
  -- log(head_rot.x)
  --code goes here
  -- if not player:isLoaded() then return end
  -- local item = player:getHeldItem():copy();
  -- if item == nil then return end

  -- if context == "FIRST_PERSON" then
  --   models.model.root.Body.RightArm:setParentType("RightArm")
  -- else
  --   models.model.root.Body.RightArm:setParentType("None")
  -- end

  -- item_stack.createItem("minecraft:stick", '["minecraft:model":"minecraft:diamond"]')
    -- item.setTag('{"minecraft:model":"minecraft:diamond"}')
  -- item.tag["minecraft:model"] = "minecraft:diamond";

end


local MIN_DISTANCE = 1.9
local MAX_DISTANCE = 2.4
local PLANTS_MATURE_STAGE = {
  ["minecraft:wheat"] = "7",
  ["minecraft:carrots"] = "7",
  ["minecraft:potatoes"] = "7"
}
local COLOR_MATURE = vec(1, 1, .6, .2)


function checkMaturePlants()
  if not(host:isHost()) then return end
  local block = player:getTargetedBlock()
  
  if isMature(block) then
    renderer:setBlockOutlineColor(COLOR_MATURE)
  else
    renderer:setBlockOutlineColor(nil)

  end
  
end

function isMature(block)
  local current_stage = block:getProperties()["age"]
  if current_stage == nil then
    return false
  end
  
  local block_mature_stage = PLANTS_MATURE_STAGE[block:getID()]
  if block_mature_stage == nil then
    return false
  end
  return current_stage == block_mature_stage
end

function events.render(delta, context, matrix)

  -- vanilla_model.PLAYER:setVisible(true)
  -- renderer:setBlockOutlineColor(100,1,100,1)
  
  local first_person = context == "FIRST_PERSON"

      vanilla_model.RIGHT_ARM:setVisible(first_person)
      vanilla_model.LEFT_ARM:setVisible(first_person)
      -- vanilla_model.RIGHT_ARM:setPos(0,0,0)
      -- vanilla_model.RIGHT_ARM:setPrimaryTexture(vanilla_model.LEFT_ARM:getPrimaryTexture())
  if context == "FIRST_PERSON" then

      -- models.model.root.Body.RightArm:setParentType("RIGHT_ARM"):setScale(2,2,2)

      -- vanilla_model.RIGHT_ARM:setScale(2,2,2)

    -- vanilla_model.RIGHT_ARM:setVisible(true)
    -- vanilla_model.RIGHT_SLEEVE:setVisible(true)
    -- models.model.root.Body.RightArm:setScale(3,3,2)

    -- renderer:offsetCameraPivot(0,1,0)
  else
          models.model.root.Body.RightArm:setParentType(nil)


  end
  translucentWhenCameraIsNear()
  -- host:setActionbar(context)
  mapOnHands()
  checkMaturePlants()

end

function translucentWhenCameraIsNear()
  if(context ~= "RENDER") then
    models.model:setOpacity(1)
    return
  end
  local distance = client:getCameraPos():sub(player:getPos()):length()
  local opacity = math.clamp(distance - MIN_DISTANCE, 0, MAX_DISTANCE) / MAX_DISTANCE
  if opacity > .9 then opacity = 1 end
  models.model:setOpacity(opacity)
end

function mapOnHands()
  
  if not(host:isHost()) then
    return
  end
  local lowerRight = host:getSlot(4);
  -- if lowerRight == nil then
  if lowerRight == nil or lowerRight:getID() ~= "minecraft:filled_map" then
    return
  end


  

  -- render:setRenderLeftArm(true)
  -- render:renderHud()
  -- models:newEntity("a")
  --   :setNbt(toJson({
  --       id = "minecraft:wolf"}))
    
end

function events.item_render(item, mode, pos, rot, scale, lefty)
  -- host:setActionbar(item:getID())
  if(item.id ~= "minecraft:filled_map") then
    return nil
  end
  
  
end



--#region shoulder 

--#endregion
