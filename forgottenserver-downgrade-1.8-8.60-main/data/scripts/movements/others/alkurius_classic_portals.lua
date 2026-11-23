local towns = {
    [9056] = 4, [9057] = 2, [9058] = 1, [9059] = 5, [9060] = 3,
    [9061] = 10, [9062] = 9, [9063] = 11, [9064] = 7, [9065] = 8,
    [9066] = 12, [9067] = 13, [9068] = 14,
}

local citizen = MoveEvent()
function citizen.onStepIn(creature, portal)
    local player = creature:getPlayer()
    local town = Town(towns[portal:getUniqueId()])
    if not player or not town then return true end

    local temple = town:getTemplePosition()
    if town:getId() == 12 and player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) < 8 then
        player:sendCancelMessage("Complete the Barbarian Test to become a citizen of Svargrond.")
        player:teleportTo(temple)
        return true
    end
    if player:getPosition() == temple or player:teleportTo(temple) then
        player:setTown(town)
        temple:sendMagicEffect(CONST_ME_TELEPORT)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are now a citizen of " .. town:getName() .. ".")
    end
    return true
end
citizen:type("stepin")
for uid in pairs(towns) do citizen:uid(uid) end
citizen:register()

local svargrond = MoveEvent()
function svargrond.onStepIn(creature)
    local player = creature:getPlayer()
    if not player then return true end
    local qualified = player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) >= 8
    local destination = qualified and Position(32212, 31131, 5) or Position(32210, 31134, 7)
    if Tile(destination) and player:teleportTo(destination) then
        destination:sendMagicEffect(CONST_ME_TELEPORT)
    end
    if not qualified then player:sendCancelMessage("Complete the Barbarian Test to access the roof.") end
    return true
end
svargrond:type("stepin")
svargrond:aid(30032)
svargrond:register()

local shrines = {
    Position(32192, 31419, 2), Position(32972, 32227, 7),
    Position(32911, 32336, 15), Position(33059, 32716, 5),
}
local origins = {
    [0] = Position(32360, 31781, 9),
    [1] = Position(32369, 32242, 6),
    [2] = Position(32958, 32077, 5),
    [4] = Position(32646, 31925, 11),
    [5] = Position(33230, 32392, 5),
    [6] = Position(33130, 32815, 4),
    [7] = Position(33266, 31835, 9),
    [8] = Position(32337, 32837, 8),
    [9] = Position(32628, 32743, 4),
    [10] = Position(32213, 31132, 8),
    [11] = Position(32786, 31245, 5),
}

local entrance = MoveEvent()
function entrance.onStepIn(creature, portal, position, fromPosition)
    local player = creature:getPlayer()
    if not player then return true end
    if player:getLevel() < 30 then
        if Tile(fromPosition) and fromPosition ~= position then player:teleportTo(fromPosition) end
        player:sendCancelMessage("You need level 30 to enter the elemental shrine.")
        return true
    end

    local offset = portal:getUniqueId() - 9069
    local origin = math.floor(offset / 4)
    local destination = shrines[offset % 4 + 1]
    if origins[origin] and Tile(destination) and player:teleportTo(destination) then
        player:questKV("elemental-shrines"):set("origin", origin)
        destination:sendMagicEffect(CONST_ME_TELEPORT)
    end
    return true
end
entrance:type("stepin")
for origin in pairs(origins) do
    for offset = 0, 3 do entrance:uid(9069 + origin * 4 + offset) end
end
entrance:register()

local exit = MoveEvent()
function exit.onStepIn(creature)
    local player = creature:getPlayer()
    if not player then return true end

    local route = player:questKV("elemental-shrines")
    local destination = origins[route:get("origin")]
    if not destination or not Tile(destination) then
        destination = player:getTown():getTemplePosition()
    end
    if Tile(destination) and player:teleportTo(destination) then
        route:remove("origin")
        destination:sendMagicEffect(CONST_ME_TELEPORT)
    end
    return true
end
exit:type("stepin")
exit:aid(9117)
exit:register()
