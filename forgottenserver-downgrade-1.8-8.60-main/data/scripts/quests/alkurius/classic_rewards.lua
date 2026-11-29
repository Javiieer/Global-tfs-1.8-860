local powerBoltsBonesAid = 57079
local powerBoltsSwordPosition = Position(32818, 32283, 8)

local powerBoltsBones = GlobalEvent("PowerBoltsBones")
function powerBoltsBones.onStartup()
    local tile = Tile(powerBoltsSwordPosition)
    local sword = tile and tile:getItemById(3265)
    if not sword or not sword:isLoadedFromMap() or tile:getItemById(4024) then
        return true
    end

    local bones = Game.createItem(4024, 1, powerBoltsSwordPosition)
    if not bones then return false end
    if not bones:setActionId(powerBoltsBonesAid) or not sword:remove() then
        bones:remove()
        return false
    end
    bones:setAttribute(ITEM_ATTRIBUTE_DECAYSTATE, DECAYING_FALSE)
    return true
end
powerBoltsBones:register()

local panpipeKeyAid = 57081
local panpipeRockPosition = Position(32652, 32107, 7)

local panpipeFixtures = GlobalEvent("PanpipeFixtures")
function panpipeFixtures.onStartup()
    local rockTile = Tile(panpipeRockPosition)
    local rock = rockTile and rockTile:getItemById(1777)
    if rock and rock:isLoadedFromMap() and rock:getActionId() == 0 then
        rock:setActionId(panpipeKeyAid)
    end

    local doorTile = Tile(Position(32643, 32128, 8))
    local door = doorTile and doorTile:getItemById(1632)
    if door and door:isLoadedFromMap() and (door:getActionId() == 0 or door:getActionId() == 4055) then
        if not door:transform(1631) then return false end
        return door:setActionId(4055)
    end
    return true
end
panpipeFixtures:register()

local outlawDoors = {
    {position = Position(32614, 32175, 9), aid = 3303},
    {position = Position(32619, 32241, 8), aid = 3301},
    {position = Position(32619, 32240, 8), aid = 3302},
    {position = Position(32620, 32199, 10), aid = 3304, closed = 6252, locked = 6251},
}

local outlawFixtures = GlobalEvent("OutlawCampDoors")
function outlawFixtures.onStartup()
    for _, entry in ipairs(outlawDoors) do
        local tile = Tile(entry.position)
        local door = tile and tile:getItemById(entry.closed or 1632)
        if door and door:isLoadedFromMap() and door:getActionId() == entry.aid then
            if not door:transform(entry.locked or 1631) or not door:setActionId(entry.aid) then
                return false
            end
        end
    end
    return true
end
outlawFixtures:register()

local rewards = {
    [panpipeKeyAid] = {
        position = panpipeRockPosition,
        quest = "panpipe-key",
        itemId = 2969,
        count = 1,
        keyActionId = 4055,
    },
    [powerBoltsBonesAid] = {
        position = powerBoltsSwordPosition,
        quest = "power-bolts-sword",
        itemId = 3265,
        count = 1,
    },
    [5639] = {
        position = Position(32084, 32181, 8),
        quest = "rookgaard-doublet",
        itemId = 3379,
        count = 1,
    },
    [5641] = {
        position = Position(32172, 32169, 7),
        quest = "rookgaard-banana",
        itemId = 3587,
        count = 1,
    },
    [5556] = {
        position = Position(33327, 32182, 7),
        quest = "plate-armor",
        itemId = 3357,
        count = 1,
    },
    [5558] = {
        position = Position(32813, 31964, 7),
        alternatePosition = Position(32800, 31959, 7),
        quest = "black-knight",
        itemId = 2969,
        count = 1,
        keyActionId = 5010,
    },
}

local uniqueRewards = {
    [3311] = {position = Position(32617, 32250, 7), quest = "outlaw-key-3301",
        itemId = 2970, count = 1, keyActionId = 3301},
    [3312] = {position = Position(32609, 32244, 7), quest = "outlaw-key-3302",
        itemId = 2969, count = 1, keyActionId = 3302},
    [3313] = {position = Position(32651, 32244, 7), quest = "outlaw-key-3303",
        itemId = 2970, count = 1, keyActionId = 3303},
    [9224] = {
        position = powerBoltsSwordPosition,
        quest = "power-bolts-sword",
        itemId = 3265,
        count = 1,
    },
    [3027] = {
        position = Position(32868, 31955, 11),
        quest = "black-knight-crown-shield",
        itemId = 3419,
        count = 1,
    },
    [9055] = {
        position = Position(32880, 31955, 11),
        quest = "black-knight-crown-armor",
        itemId = 3381,
        count = 1,
    },
    [2286] = {
        position = Position(32248, 31866, 8),
        quest = "white-raven-monastery",
        itemId = 3205,
        count = 1,
    },
    [50046] = {
        position = Position(32599, 31776, 9),
        quest = "femor-power-ring",
        itemId = 3050,
        count = 1,
        preferBackpack = true,
    },
    [50047] = {
        position = Position(32601, 31776, 9),
        quest = "femor-bronze-amulet",
        itemId = 3056,
        subtype = 200,
        preferBackpack = true,
    },
    [50058] = {
        position = Position(32757, 31953, 9),
        quest = "green-claw-voodoo-doll",
        itemId = 3209,
        count = 1,
    },
    [50059] = {
        position = Position(32757, 31957, 9),
        quest = "green-claw-magic-light-wand",
        itemId = 3046,
        count = 1,
    },
}

local action = Action()

function action.onUse(player, source)
    local reward = uniqueRewards[source:getUniqueId()] or rewards[source:getActionId()]
    if not reward then
        return false
    end

    local position = source:getPosition()
    if position ~= reward.position and position ~= reward.alternatePosition then
        return false
    end

    local quest = player:questKV(reward.quest)
    if quest:get("reward") then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    local item = Game.createItem(reward.itemId, reward.subtype or reward.count)
    if not item then
        player:sendCancelMessage("The reward is unavailable.")
        return true
    end

    if reward.keyActionId then
        item:setActionId(reward.keyActionId)
    end

    local name = item:getName()
    local backpack = reward.preferBackpack and player:getSlotItem(CONST_SLOT_BACKPACK)
    local result
    if backpack and backpack:isContainer() then
        result = backpack:addItemEx(item)
    else
        result = player:addItemEx(item)
    end
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end

    quest:set("reward", true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. name .. ".")
    return true
end

for aid in pairs(rewards) do
    action:aid(aid)
end
for uid in pairs(uniqueRewards) do
    action:uid(uid)
end
action:register()
