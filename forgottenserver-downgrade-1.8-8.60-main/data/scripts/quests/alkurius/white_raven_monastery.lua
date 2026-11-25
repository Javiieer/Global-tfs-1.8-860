local wallId = 2128
local readyLever, usedLever = 2772, 2773
local openTime = 100 * 1000
local switches = {
    [49998] = {lever = Position(32313, 31908, 12), wall = Position(32259, 31891, 10)},
    [49999] = {lever = Position(32210, 31888, 12), wall = Position(32259, 31890, 10)},
}

local function closeWall(switch)
    switch.timer = nil
    local tile = Tile(switch.wall)
    local leverTile = Tile(switch.lever)
    local lever = leverTile and leverTile:getItemById(usedLever)
    if not tile or not lever then return end

    if not tile:getItemById(wallId) then
        if tile:getCreatureCount() > 0 or not Game.createItem(wallId, 1, switch.wall) then
            switch.timer = addEvent(closeWall, 1000, switch)
            return
        end
    end
    lever:transform(readyLever)
end

local wallSwitch = Action()
function wallSwitch.onUse(player, item)
    local switch = switches[item:getUniqueId()]
    if not switch or item:getPosition() ~= switch.lever then return false end
    if item:getId() == usedLever then
        player:sendCancelMessage("The lever has already been used.")
        return true
    end
    if item:getId() ~= readyLever then return false end

    local tile = Tile(switch.wall)
    local wall = tile and tile:getItemById(wallId)
    if not wall or not wall:remove() then return false end
    item:transform(usedLever)
    switch.wall:sendMagicEffect(CONST_ME_MAGIC_RED)
    switch.timer = addEvent(closeWall, openTime, switch)
    return true
end
for uid in pairs(switches) do
    wallSwitch:uid(uid)
end
wallSwitch:register()

-- Dropping into the diary chamber closes the passage for the next party.
local chamber = MoveEvent()
function chamber.onStepIn(creature, _, _, fromPosition)
    if not creature:isPlayer() or fromPosition.z ~= 10 then return true end
    for _, switch in pairs(switches) do
        if switch.timer then
            stopEvent(switch.timer)
            closeWall(switch)
        end
    end
    return true
end
chamber:type("stepin")
chamber:position(Position(32262, 31887, 11))
chamber:register()

local corpsePosition = Position(32262, 31861, 11)
local diaryReward = Action()
function diaryReward.onUse(player, corpse)
    if corpse:getPosition() ~= corpsePosition or corpse:getId() ~= 4240 or not corpse:isContainer() then
        return false
    end

    local progress = player:questKV("white-raven-monastery")
    if progress:get("diary-claimed") then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    -- The OTBM stores the diary in a backpack with Fugio's belongings.
    local template = corpse:getItem(0)
    if not template or template:getId() ~= 2854 or not template:isContainer()
        or template:getItemCountById(3212) ~= 1 then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end

    local backpack = template:clone()
    if not backpack then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end

    local result = player:addItemEx(backpack, false)
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end
    progress:set("diary-claimed", true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found a backpack.")
    return true
end
diaryReward:uid(51003)
diaryReward:register()
