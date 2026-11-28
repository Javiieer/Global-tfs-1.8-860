local flamePosition = Position(32250, 31892, 14)
local sealRoom = Position(32261, 31849, 15)

local flame = MoveEvent()
function flame.onStepIn(player, _, position, fromPosition)
    if not player:isPlayer() or position ~= flamePosition then
        return true
    end

    local seal = Storage.Quest.U7_2.TheQueenOfTheBanshees.FourthSeal
    local progress = player:questKV("banshees-sacrifice")
    if player:getStorageValue(seal) >= 1 then
        player:teleportTo(fromPosition, true)
        player:sendCancelMessage("You have already claimed this seal.")
    elseif not progress:get("blood-offered") then
        player:teleportTo(fromPosition, true)
        player:sendCancelMessage("Offer blood at the altar before crossing the flame.")
    elseif player:teleportTo(sealRoom) then
        player:setStorageValue(seal, 1)
        progress:remove("blood-offered")
    end
    return true
end
flame:type("stepin")
flame:uid(50014)
flame:register()
