local correctTile, wrongTile = 50014, 50015
local pathStart = Position(32185, 31939, 14)
local flamePosition = Position(32192, 31938, 14)
local sealRoom = Position(32268, 31856, 15)

local path = MoveEvent()
function path.onStepIn(player, item, position)
    if not player:isPlayer() or position.z ~= 14 or position.x < 32187 or position.x > 32191
        or position.y < 31936 or position.y > 31940 then
        return true
    end

    if item:getActionId() == correctTile then
        position:sendMagicEffect(CONST_ME_MAGIC_GREEN, player:getInstanceId())
    elseif player:teleportTo(pathStart) then
        player:sendCancelMessage("You stepped off the true path.")
    end
    return true
end
path:type("stepin")
path:aid(correctTile, wrongTile)
path:register()

local flame = MoveEvent()
function flame.onStepIn(player, _, position)
    if not player:isPlayer() or position ~= flamePosition then
        return true
    end

    local seal = Storage.Quest.U7_2.TheQueenOfTheBanshees.FifthSeal
    if player:getStorageValue(seal) >= 1 then
        if player:teleportTo(pathStart) then
            player:sendCancelMessage("You have already claimed this seal.")
        end
    elseif player:teleportTo(sealRoom) then
        player:setStorageValue(seal, 1)
    end
    return true
end
flame:type("stepin")
flame:uid(50012)
flame:register()
