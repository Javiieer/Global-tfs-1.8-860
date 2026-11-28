local rewardChests = {
    [4015] = 3388,
    [4016] = 3288,
    [4017] = 3319,
    [4018] = 2856,
}

local reward = Action()

function reward.onUse(player, chest)
    local expectedItem = rewardChests[chest:getUniqueId()]
    if not expectedItem or not chest:isContainer() then
        player:sendCancelMessage("This chest has no configured reward.")
        return true
    end

    local quest = player:questKV("annihilator")
    if quest:get("reward") then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed an Annihilator reward.")
        return true
    end

    local template = chest:getSize() == 1 and chest:getItem(0)
    if not template or template:getId() ~= expectedItem then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end

    local item = template:clone()
    if not item then
        player:sendCancelMessage("The reward could not be created.")
        return true
    end

    local name = item:getName()
    local result = player:addItemEx(item)
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end

    quest:set("reward", true)
    quest:set("completedAt", os.time())
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. name .. ".")
    return true
end

reward:aid(2215)
reward:register()

local door = Action()

function door.onUse(player, item)
    local access = getAnnihilatorDoorAccess(player, item)
    if access == nil then
        return false
    end
    if not access then
        player:sendCancelMessage("The door is sealed.")
        return true
    end

    if item:getId() == 5113 then
        item:transform(5114)
    end
    player:teleportTo(item:getPosition(), true)
    return true
end

door:aid(2214)
door:register()
