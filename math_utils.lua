function rotatePosition(pos, angle)
    local originalAngle = toDegree(math.atan2(pos.z, pos.x))
    local length = vec(pos.x,0,pos.z):length()

    local newAngle = toRadian(originalAngle + angle)
    local newPos = vec(math.cos(newAngle), pos.y, math.sin(newAngle))*length
    -- host:setActionbar(newPos.x .. " " .. newPos.z)
    -- host:setActionbar(originalAngle)
    -- host:setActionbar(originalAngle .. " " .. newAngle)
    return newPos
end

function toDegree(rad) return rad * 180 / math.pi end
function toRadian(deg) return deg * math.pi / 180 end


function fixYaw(yaw)
  return (yaw + 180) % 360 - 180
end

return rotatePosition, fixYaw