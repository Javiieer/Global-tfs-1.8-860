local position = Position(33063, 31624, 15)
local contents = {
    {id = 3114, count = 1},
    {id = 3034, count = 2},
    {id = 3049, count = 1},
    {id = 3115, count = 1},
    {id = 2972, count = 1, key = 6010},
}

local action = Action()
function action.onUse(player, chest)
    if chest:getId() ~= 2474 or chest:getPosition() ~= position then
        return false
    end

    local quest = player:questKV("parchment-room")
    if quest:get("reward") then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    local bag = Game.createItem(2853, 1)
    if not bag then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end
    for _, reward in ipairs(contents) do
        local item = bag:addItem(reward.id, reward.count)
        if not item then
            player:sendCancelMessage("The reward is unavailable.")
            return true
        end
        if reward.key then
            item:setActionId(reward.key)
        end
    end

    local result = player:addItemEx(bag)
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end

    quest:set("reward", true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found a bag.")
    return true
end
action:uid(3004)
action:register()

local parchmentId = 2819
local trapActionId = 60999
local demonPositions = {
    Position(33060, 31623, 15),
    Position(33066, 31623, 15),
    Position(33060, 31627, 15),
    Position(33066, 31627, 15),
}

local function resetParchment()
    local tile = Tile(position)
    if not tile then
        return
    end

    local parchment = tile:getItemById(parchmentId) or Game.createItem(parchmentId, 1, position)
    if parchment then
        parchment:setActionId(trapActionId)
    end
end

local trap = MoveEvent()
function trap.onRemoveItem(parchment, _, fromPosition)
    if parchment:getId() ~= parchmentId or fromPosition ~= position
        or parchment:getActionId() ~= trapActionId then
        return true
    end

    parchment:removeAttribute(ITEM_ATTRIBUTE_ACTIONID)
    for _, demonPosition in ipairs(demonPositions) do
        Game.createMonster("Demon", demonPosition)
    end
    addEvent(resetParchment, 2 * 60 * 60 * 1000)
    return true
end
trap:type("removeitem")
trap:aid(trapActionId)
trap:register()
