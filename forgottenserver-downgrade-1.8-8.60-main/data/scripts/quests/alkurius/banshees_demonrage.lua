local switches = {
    {uid = 50015, position = Position(32220, 31843, 15)},
    {uid = 50016, position = Position(32220, 31845, 15)},
    {uid = 50017, position = Position(32220, 31844, 15)},
    {uid = 50018, position = Position(32220, 31842, 15)},
    {uid = 50019, position = Position(32220, 31846, 15)},
}
local readyLever, usedLever = 2773, 2772
local emptyBasin, litBasin = 2114, 2113
local basinPositions = {
    Position(32214, 31850, 15),
    Position(32215, 31850, 15),
    Position(32216, 31850, 15),
}
local flamePosition = Position(32215, 31849, 15)
local sealRoom = Position(32271, 31857, 15)
local northSpawn = Position(32215, 31835, 15)
local southSpawn = Position(32215, 31840, 15)

local function setBasins(fromId, toId)
    for _, position in ipairs(basinPositions) do
        local tile = Tile(position)
        local basin = tile and tile:getItemById(fromId)
        if basin then
            basin:transform(toId)
        end
    end
end

local function readLevers()
    local levers, nextLever = {}, nil
    for index, definition in ipairs(switches) do
        local tile = Tile(definition.position)
        local lever = tile and (tile:getItemById(readyLever) or tile:getItemById(usedLever))
        if not lever or lever:getUniqueId() ~= definition.uid then
            return nil
        end
        levers[index] = lever
        if not nextLever and lever:getId() == readyLever then
            nextLever = index
        end
    end
    return levers, nextLever
end

local plate = MoveEvent()
function plate.onStepIn(player, _, position)
    if not player:isPlayer() or position.y ~= 31838 or position.z ~= 15
        or (position.x ~= 32215 and position.x ~= 32216) then
        return true
    end

    local progress = player:questKV("banshees-demonrage")
    if progress:get("warlocks-summoned") then
        return true
    end

    local north = Game.createMonster("Warlock", northSpawn, false, true)
    if not north then
        return true
    end
    if not Game.createMonster("Warlock", southSpawn, false, true) then
        north:remove()
        return true
    end
    progress:set("warlocks-summoned", true)
    position:sendMagicEffect(CONST_ME_MAGIC_RED)
    return true
end
plate:type("stepin")
plate:aid(50016)
plate:register()

local switch = Action()
function switch.onUse(player, item)
    local levers, nextLever = readLevers()
    if player:getStorageValue(Storage.Quest.U7_2.TheQueenOfTheBanshees.ThirdSeal) >= 1
        or not levers or not nextLever or item:getUniqueId() ~= switches[nextLever].uid then
        item:getPosition():sendMagicEffect(CONST_ME_ENERGYHIT)
        player:sendCancelMessage("The lever does not react.")
        return true
    end

    item:transform(usedLever)
    item:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
    if nextLever == #switches then
        setBasins(emptyBasin, litBasin)
    end
    return true
end
for _, definition in ipairs(switches) do
    switch:uid(definition.uid)
end
switch:register()

local flame = MoveEvent()
function flame.onStepIn(player, _, position, fromPosition)
    if not player:isPlayer() or position ~= flamePosition then
        return true
    end

    local seal = Storage.Quest.U7_2.TheQueenOfTheBanshees.ThirdSeal
    local levers, nextLever = readLevers()
    if player:getStorageValue(seal) >= 1 then
        player:teleportTo(fromPosition, true)
        player:sendCancelMessage("You have already claimed this seal.")
    elseif not levers or nextLever then
        player:teleportTo(fromPosition, true)
        player:sendCancelMessage("The flame is sealed. Pull the five levers in order.")
    elseif player:teleportTo(sealRoom) then
        player:setStorageValue(seal, 1)
        for _, lever in ipairs(levers) do
            lever:transform(readyLever)
        end
        setBasins(litBasin, emptyBasin)
    end
    return true
end
flame:type("stepin")
flame:uid(50020)
flame:register()
