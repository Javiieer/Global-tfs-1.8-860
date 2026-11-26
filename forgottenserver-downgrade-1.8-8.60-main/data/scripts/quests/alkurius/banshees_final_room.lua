local rewards = {
    [9165] = { position = Position(32226, 31896, 15), itemId = 3049, name = "a stealth ring" },
    [9166] = { position = Position(32212, 31896, 15), itemId = 3081, name = "a stone skin amulet" },
    [9167] = { position = Position(32212, 31910, 15), itemId = 3428, name = "a tower shield" },
    [9168] = { position = Position(32226, 31910, 15), itemId = 3281, name = "a giant sword" },
    [9169] = { position = Position(32220, 31912, 15), itemId = 3035, count = 100, name = "100 platinum coins" },
    [9170] = { position = Position(32218, 31912, 15), itemId = 3079, name = "boots of haste" },
}
local questKey = "queen-of-the-banshees"
local portalPosition = Position(32219, 31913, 15)
local ghostlandsExit = Position(32221, 31859, 7)

local rewardAction = Action()
function rewardAction.onUse(player, chest)
    local uid = chest:getUniqueId()
    local expected = rewards[uid]
    if not expected or chest:getPosition() ~= expected.position or not chest:isContainer() then
        return false
    end

    local progress = player:questKV(questKey)
    local seals = Storage.Quest.U7_2.TheQueenOfTheBanshees
    if player:getStorageValue(seals.LastSeal) ~= 1 or progress:get("left-reward-room") then
        player:sendCancelMessage("The chest is sealed.")
        return true
    end

    local claims = progress:scoped("chest")
    local key = tostring(uid)
    if claims:get(key) then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    local template = chest:getItem(0)
    if chest:getSize() ~= 1 or not template or template:getId() ~= expected.itemId
        or (expected.count and template:getCount() ~= expected.count) then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end

    local reward = template:clone()
    if not reward then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end

    local backpack = player:getSlotItem(CONST_SLOT_BACKPACK)
    local result = backpack and backpack:isContainer() and backpack:addItemEx(reward)
        or player:addItemEx(reward, false)
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end

    claims:set(key, true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. expected.name .. ".")
    return true
end

for uid in pairs(rewards) do
    rewardAction:uid(uid)
end
rewardAction:register()

local exit = MoveEvent()
function exit.onStepIn(player, _, position)
    if player:isPlayer() and position == portalPosition and player:teleportTo(ghostlandsExit) then
        player:questKV(questKey):set("left-reward-room", true)
        ghostlandsExit:sendMagicEffect(CONST_ME_TELEPORT, player:getInstanceId())
    end
    return true
end
exit:type("stepin")
exit:uid(50022)
exit:register()
