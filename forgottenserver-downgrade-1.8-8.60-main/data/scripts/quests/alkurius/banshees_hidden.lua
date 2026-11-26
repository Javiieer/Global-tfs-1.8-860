local leverPosition = Position(32266, 31863, 11)
local stairPosition = Position(32266, 31860, 11)
local flamePosition = Position(32278, 31903, 13)
local sealRoom = Position(32266, 31849, 15)

local stairLever = Action()
function stairLever.onUse(player, item)
    if item:getPosition() ~= leverPosition then
        return false
    end

    local tile = Tile(stairPosition)
    local ground = tile and tile:getGround()
    if not ground or ground:getId() ~= 411 then
        player:sendCancelMessage("The passage is unavailable.")
        return true
    end

    local wall = tile:getItemById(2128)
    if not wall then
        player:sendCancelMessage("The lever has already been used.")
        return true
    end
    if wall:remove() then
        item:transform(2773)
        stairPosition:sendMagicEffect(CONST_ME_MAGIC_RED)
    end
    return true
end
stairLever:uid(50002)
stairLever:register()

local guardians = {
    {name = "Ghost", position = Position(32276, 31902, 13)},
    {name = "Ghost", position = Position(32274, 31902, 13)},
    {name = "Demon Skeleton", position = Position(32276, 31904, 13)},
}

local flame = MoveEvent()
function flame.onStepIn(player, _, position, fromPosition)
    if not player:isPlayer() or position ~= flamePosition then
        return true
    end

    local seal = Storage.Quest.U7_2.TheQueenOfTheBanshees.FirstSeal
    if player:getStorageValue(seal) >= 1 then
        player:teleportTo(fromPosition, true)
        return true
    end

    if not player:teleportTo(sealRoom) then
        player:sendCancelMessage("The passage is unavailable.")
        return true
    end
    player:setStorageValue(seal, 1)
    for _, guardian in ipairs(guardians) do
        Game.createMonster(guardian.name, guardian.position, false, true)
    end
    return true
end
flame:type("stepin")
flame:uid(50004)
flame:register()
