local knight = VOCATION.ID.KNIGHT
local paladin = VOCATION.ID.PALADIN
local sorcerer = VOCATION.ID.SORCERER
local druid = VOCATION.ID.DRUID

-- The converted map preserves the guild chests as empty reward markers.
local rewards = {
    [61902] = {knight, Position(32091, 31976, 8), {3375, 3359}},
    [61903] = {knight, Position(32092, 31976, 8), {3372, 3409}},
    [61904] = {knight, Position(32084, 31976, 8), {7774}, key = "knight-weapon"},
    [61905] = {knight, Position(32085, 31976, 8), {3327}, key = "knight-weapon"},
    [61906] = {knight, Position(32086, 31976, 8), {7773}, key = "knight-weapon"},
    [61907] = {paladin, Position(32110, 31976, 8), {3571}},
    [61908] = {paladin, Position(32112, 31976, 8), {8095}},
    [61909] = {paladin, Position(32111, 31977, 8), {3350}},
    [61910] = {paladin, Position(32105, 31978, 8), {}, ammunition = true},
    [61911] = {sorcerer, Position(32083, 32012, 8), {7992}},
    [61912] = {sorcerer, Position(32087, 32012, 8), {7991}},
    [61913] = {sorcerer, Position(32081, 32007, 8), {3059}},
    [61914] = {sorcerer, Position(32089, 32007, 8), {3074}},
    [61915] = {druid, Position(32114, 32008, 8), {7992}},
    [61916] = {druid, Position(32117, 32008, 8), {7991}},
    [61917] = {druid, Position(32119, 32011, 8), {3059}},
    [61918] = {druid, Position(32108, 32007, 8), {3066}},
}

local function createReward(reward)
    local items = reward[3]
    if #items == 1 then
        return Game.createItem(items[1], 1)
    end

    local bag = Game.createItem(2853, 1)
    if not bag then return nil end
    if reward.ammunition then
        if not bag:addItem(3447, 100) or not bag:addItem(3277, 5) then return nil end
    else
        for _, itemId in ipairs(items) do
            if not bag:addItem(itemId, 1) then return nil end
        end
    end
    return bag
end

local action = Action()
function action.onUse(player, chest)
    local uid = chest:getUniqueId()
    local reward = rewards[uid]
    if not reward or chest:getPosition() ~= reward[2] or not chest:isContainer() then
        return false
    end

    local town = player:getTown()
    if not town or town:getName() ~= "Island of Destiny" or player:getVocation():getId() ~= reward[1] then
        player:sendCancelMessage("This chest is reserved for members of this guild.")
        return true
    end

    local progress = player:questKV("island-of-destiny")
    local key = reward.key or tostring(uid)
    if progress:get(key) then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    local item = createReward(reward)
    if not item then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end
    local name = item:getName()
    local result = player:addItemEx(item, false)
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end
    progress:set(key, true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. name .. ".")
    return true
end

for uid in pairs(rewards) do
    action:uid(uid)
end
action:register()
