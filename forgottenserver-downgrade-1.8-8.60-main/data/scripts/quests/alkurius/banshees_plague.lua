local whitePedestal = Position(32173, 31871, 15)
local blackPedestal = Position(32180, 31871, 15)
local flamePosition = Position(32171, 31853, 15)
local sealRoom = Position(32272, 31849, 15)

local function returnToOrigin(player, origin, message)
    player:teleportTo(origin, true)
    player:sendCancelMessage(message)
    return true
end

local portal = MoveEvent()
function portal.onStepIn(player, _, position, fromPosition)
    if not player:isPlayer() or position.y ~= 31869 or position.z ~= 15
        or (position.x ~= 32176 and position.x ~= 32177) then
        return true
    end

    local seal = Storage.Quest.U7_2.TheQueenOfTheBanshees.SecondSeal
    if player:getStorageValue(seal) >= 1 then
        return returnToOrigin(player, fromPosition, "You have already claimed this seal.")
    end

    local west = Tile(whitePedestal)
    local east = Tile(blackPedestal)
    local whitePearl = west and west:getItemById(3026)
    local blackPearl = east and east:getItemById(3027)
    if not whitePearl or not blackPearl then
        return returnToOrigin(player, fromPosition, "Place a white pearl and a black pearl on the pedestals.")
    end

    local destination = Position(position.x, 31863, 15)
    if not player:teleportTo(destination) then
        return returnToOrigin(player, fromPosition, "The passage is unavailable.")
    end

    whitePearl:remove(1)
    blackPearl:remove(1)
    whitePedestal:sendMagicEffect(CONST_ME_MAGIC_RED)
    blackPedestal:sendMagicEffect(CONST_ME_MAGIC_RED)
    return true
end
portal:type("stepin")
portal:aid(50017)
portal:register()

local flame = MoveEvent()
function flame.onStepIn(player, _, position, fromPosition)
    if not player:isPlayer() or position ~= flamePosition then
        return true
    end

    local seal = Storage.Quest.U7_2.TheQueenOfTheBanshees.SecondSeal
    if player:getStorageValue(seal) >= 1 then
        return returnToOrigin(player, fromPosition, "You have already claimed this seal.")
    end

    if not player:teleportTo(sealRoom) then
        return returnToOrigin(player, fromPosition, "The passage is unavailable.")
    end

    player:setStorageValue(seal, 1)
    return true
end
flame:type("stepin")
flame:uid(50021)
flame:register()
