local chests = {
    [1296] = {quest = "behemoth", item = 3360, position = Position(33298, 31658, 13)},
    [1297] = {quest = "behemoth", item = 3420, position = Position(33297, 31658, 13)},
    [1298] = {quest = "behemoth", item = 2853, position = Position(33294, 31658, 13)},
    [1299] = {quest = "behemoth", item = 3315, position = Position(33295, 31658, 13)},
    [2212] = {quest = "demon-helmet", item = 3420, position = Position(33313, 31576, 15)},
    [2213] = {quest = "demon-helmet", item = 3387, position = Position(33313, 31575, 15)},
    [2214] = {quest = "demon-helmet", item = 3554, position = Position(33313, 31574, 15)},
    [9158] = {quest = "desert-dungeon", item = 3035, position = Position(32668, 32069, 8)},
    [9159] = {quest = "desert-dungeon", item = 2857, position = Position(32675, 32069, 8)},
    [64114] = {quest = "bear-room", item = 3358, position = Position(32141, 32097, 11)},
    [64115] = {quest = "bear-room", item = 3354, position = Position(32144, 32096, 11)},
    [64116] = {quest = "bear-room", item = 2853, position = Position(32146, 32097, 11)},
    [64117] = {quest = "present", item = 2854, position = Position(32149, 32105, 11)},
    [64119] = {quest = "combat-knife", item = 3292, position = Position(32102, 32235, 8)},
    [64120] = {quest = "rapier", item = 3272, position = Position(32099, 32198, 9)},
    [64130] = {quest = "short-sword", item = 2821, position = Position(32171, 32197, 7)},
    [64113] = {quest = "bear-room", item = 2970, itemAction = 4601, position = Position(32150, 32112, 12)},
    [64110] = {quest = "katana", item = 2969, itemAction = 4603, position = Position(32176, 32132, 9)},
    [64111] = {quest = "katana", item = 3300, position = Position(32174, 32149, 11)},
    [64112] = {quest = "katana", item = 3367, position = Position(32175, 32145, 11)},
    [9197] = {quest = "triangle-tower", contents = {3083, 3029, 3097}, position = Position(32565, 32119, 3)},
    [9212] = {quest = "alawar-vault", item = 3026, position = Position(32105, 31567, 9)},
    [9213] = {quest = "alawar-vault", item = 3301, position = Position(32109, 31567, 9)},
}

local function cloneReward(chest, reward)
    if not reward.contents then
        local template = chest:getSize() == 1 and chest:getItem(0)
        if not template or template:getId() ~= reward.item then return nil end
        if reward.itemAction and template:getActionId() ~= reward.itemAction then return nil end
        return template:clone()
    end
    if chest:getSize() ~= #reward.contents then return nil end

    local expected = {}
    for _, id in ipairs(reward.contents) do expected[id] = (expected[id] or 0) + 1 end
    local bag = Game.createItem(2853, 1)
    if not bag then return nil end
    for index = 0, chest:getSize() - 1 do
        local template = chest:getItem(index)
        local id = template and template:getId()
        if not id or (expected[id] or 0) == 0 then return nil end
        expected[id] = expected[id] - 1
        local item = template:clone()
        if not item or bag:addItemEx(item) ~= RETURNVALUE_NOERROR then return nil end
    end
    return bag
end

local action = Action()
function action.onUse(player, chest)
    local uid = chest:getUniqueId()
    local reward = chests[uid]
    if not reward or chest:getPosition() ~= reward.position or not chest:isContainer() then
        return false
    end

    local progress = player:questKV(reward.quest):scoped("chest")
    local key = tostring(uid)
    if progress:get(key) then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    local item = cloneReward(chest, reward)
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

    progress:set(key, true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. name .. ".")
    return true
end

for uid in pairs(chests) do
    action:uid(uid)
end
action:register()
