local chests = {
    [50080] = {position = Position(32032, 32276, 5), item = 2853, contents = 3562},
    [50082] = {position = Position(32033, 32278, 8), item = 2920},
    [50083] = {position = Position(32033, 32275, 7)}, -- Non-classic starter items.
    [50093] = {position = Position(32059, 32265, 7), item = 3457, requiresFirewood = true},
    [50094] = {position = Position(32067, 32264, 8), item = 3003},
}

local action = Action()

function action.onUse(player, chest)
    local uid = chest:getUniqueId()
    local reward = chests[uid]
    if not reward or chest:getPosition() ~= reward.position or chest:getId() ~= 7757 then
        return false
    end

    local tutorial = player:questKV("the-beginning")
    if not reward.item or (reward.requiresFirewood and (tutorial:scoped("zirella"):get("greeting") or 0) < 8) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "The chest is locked.")
        return true
    end

    local claims = tutorial:scoped("chests")
    local key = tostring(uid)
    if claims:get(key) then
        player:sendTextMessage(MESSAGE_INFO_DESCR, "The chest is empty.")
        return true
    end

    local item = Game.createItem(reward.item, 1)
    if not item or (reward.contents and not item:addItem(reward.contents, 1)) then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end

    local result = player:addItemEx(item, false)
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end

    claims:set(key, true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. item:getName() .. ".")
    return true
end

for uid in pairs(chests) do
    action:uid(uid)
end
action:register()
