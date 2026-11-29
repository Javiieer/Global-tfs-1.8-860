local treePosition = Position(32769, 31968, 7)
local coffinPosition = Position(32775, 32006, 11)
local silverBroochContents = {
    {3017, 1}, -- Silver Brooch
    {3030, 2}, -- Small Ruby
    {3028, 3}, -- Small Diamond
}

local function createSilverBroochReward()
    local bag = Game.createItem(2853, 1)
    if not bag then
        return nil
    end
    for _, reward in ipairs(silverBroochContents) do
        if not bag:addItem(reward[1], reward[2]) then
            bag:remove()
            return nil
        end
    end
    return bag
end

local rewards = {
    [50032] = {
        source = 3634,
        position = treePosition,
        quest = "blood-herb",
        create = function() return Game.createItem(3734, 1) end,
    },
    [9185] = {
        source = 2476,
        position = coffinPosition,
        quest = "silver-brooch",
        create = createSilverBroochReward,
    },
}

local action = Action()
function action.onUse(player, item)
    local reward = rewards[item:getUniqueId()]
    if not reward or item:getId() ~= reward.source or item:getPosition() ~= reward.position then
        return false
    end

    local progress = player:questKV(reward.quest)
    if progress:get("claimed") then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    local prize = reward.create()
    if not prize then
        player:sendCancelMessage("The reward could not be created.")
        return true
    end
    local name = prize:getName()
    local result = player:addItemEx(prize, false)
    if result ~= RETURNVALUE_NOERROR then
        prize:remove()
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end
    progress:set("claimed", true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. name .. ".")
    return true
end

for uid in pairs(rewards) do
    action:uid(uid)
end
action:register()
