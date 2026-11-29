local unlitFire, litFire = 1998, 1996
local restingLever, pulledLever = 2772, 2773
local flamePosition = Position(32311, 31978, 13)
local sealRoom = Position(32261, 31856, 15)

local switches = {
    [50005] = {lever = Position(32310, 31975, 13), fire = Position(32309, 31975, 13), required = litFire},
    [50006] = {lever = Position(32310, 31976, 13), fire = Position(32309, 31976, 13), required = litFire},
    [50007] = {lever = Position(32312, 31975, 13), fire = Position(32311, 31975, 13), required = litFire},
    [50008] = {lever = Position(32312, 31976, 13), fire = Position(32311, 31976, 13), required = litFire},
    [50009] = {lever = Position(32314, 31975, 13), fire = Position(32313, 31975, 13), required = unlitFire},
    [50010] = {lever = Position(32314, 31976, 13), fire = Position(32313, 31976, 13), required = unlitFire},
}

local leverAction = Action()
function leverAction.onUse(player, item)
    local switch = switches[item:getUniqueId()]
    if not switch or item:getPosition() ~= switch.lever then
        return false
    end

    local tile = Tile(switch.fire)
    local fire = tile and (tile:getItemById(unlitFire) or tile:getItemById(litFire))
    if not fire then
        player:sendCancelMessage("The campfire is unavailable.")
        return true
    end

    local lighting = fire:getId() == unlitFire
    if fire:transform(lighting and litFire or unlitFire) then
        item:transform(lighting and pulledLever or restingLever)
    end
    return true
end
for uid in pairs(switches) do
    leverAction:uid(uid)
end
leverAction:register()

local function combinationIsReady()
    for _, switch in pairs(switches) do
        local tile = Tile(switch.fire)
        if not tile or not tile:getItemById(switch.required) then
            return false
        end
    end
    return true
end

local flame = MoveEvent()
function flame.onStepIn(player, _, position, fromPosition)
    if not player:isPlayer() or position ~= flamePosition then
        return true
    end

    local seal = Storage.Quest.U7_2.TheQueenOfTheBanshees.SixthSeal
    if player:getStorageValue(seal) >= 1 then
        player:teleportTo(fromPosition, true)
        player:sendCancelMessage("You have already claimed this seal.")
    elseif not combinationIsReady() then
        player:teleportTo(fromPosition, true)
        player:sendCancelMessage("The campfires are not set correctly.")
    elseif player:teleportTo(sealRoom) then
        player:setStorageValue(seal, 1)
    end
    return true
end
flame:type("stepin")
flame:uid(50011)
flame:register()
