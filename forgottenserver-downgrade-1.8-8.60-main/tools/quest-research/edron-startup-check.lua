-- Install temporarily as a GlobalEvent in a disposable game instance only.
local probe = GlobalEvent("EdronQuestStartupCheck")

local function callbacks(path, overrides)
    local events = {}
    local environment = setmetatable({
        Action = function()
            return {
                uid = function(self, uid) events[uid] = self end,
                register = function() end,
            }
        end,
    }, {__index = _G})
    for key, value in pairs(overrides or {}) do environment[key] = value end
    local chunk
    if setfenv then
        chunk = assert(loadfile(path))
        setfenv(chunk, environment)
    else
        chunk = assert(loadfile(path, "t", environment))
    end
    chunk()
    return events
end

function probe.onStartup()
    local levers = callbacks("data/scripts/quests/alkurius/edron_levers.lua")
    local chests = callbacks("data/scripts/quests/alkurius/edron_rewards.lua")
    local function lookup(x, y, z, id)
        return assert(assert(Tile(Position(x,y,z))):getItemById(id), "Missing " .. id .. " at " .. x .. "," .. y .. "," .. z)
    end
    local player = {sendCancelMessage = function(_, text) error(text) end}

    local behemoth = lookup(33290,31715,12,2772)
    assert(behemoth:getUniqueId() == 2007)
    for x = 33295,33299 do lookup(x,31677,15,1791) end
    assert(levers[2007].onUse(player, behemoth))
    for x = 33295,33299 do
        local pos = Position(x,31677,15)
        assert(not Tile(pos):getItemById(1791))
        assert(Game.createItem(1791,1,pos))
    end
    assert(behemoth:getId() == 2773)
    behemoth:transform(2772)
    print("EDRON_CHECK Behemoth: all five rocks removed and restored")

    local demon = lookup(33330,31574,15,2772)
    local stoneTile = assert(Tile(Position(33314,31575,15)))
    local portalTile = assert(Tile(Position(33316,31574,15)))
    assert(demon:getUniqueId() == 2005 and stoneTile:getItemById(1842))
    assert(levers[2005].onUse(player, demon))
    assert(demon:getId() == 2773 and not stoneTile:getItemById(1842))
    assert(portalTile:getItemById(1949):getDestination() == Position(33322,31592,14))
    assert(levers[2005].onUse(player, demon))
    assert(demon:getId() == 2772 and stoneTile:getItemById(1842) and not portalTile:getItemById(1949))
    print("EDRON_CHECK Demon Helmet: teleport created, destination verified and lever reset")

    local rewards = {
        {1296,33298,31658,13,3360}, {1297,33297,31658,13,3420},
        {1298,33294,31658,13,2853}, {1299,33295,31658,13,3315},
        {2212,33313,31576,15,3420}, {2213,33313,31575,15,3387}, {2214,33313,31574,15,3554},
    }
    local stored, grants = {}, 0
    local scope = {
        scoped = function(self) return self end,
        get = function(_, key) return stored[key] end,
        set = function(_, key, value) stored[key] = value end,
    }
    player.questKV = function() return scope end
    player.sendTextMessage = function() end
    local unpackRow = table.unpack or unpack
    for _, row in ipairs(rewards) do
        local uid, x, y, z, id = unpackRow(row)
        local chest = lookup(x,y,z,2472)
        assert(chest:getUniqueId() == uid)
        player.addItemEx = function(_, reward)
            assert(reward:getId() == id)
            if id == 2853 then assert(reward:getSize() == 5) end
            grants = grants + 1
            return RETURNVALUE_NOERROR
        end
        local before = grants
        assert(chests[uid].onUse(player, chest))
        assert(chests[uid].onUse(player, chest))
        assert(grants == before + 1)
    end
    print("EDRON_CHECK Seven map chests: objects, bag contents and duplicate claim verified")

    local trap, timer, demons = nil, nil, 0
    local parchmentActions = callbacks("data/scripts/quests/alkurius/parchment_reward.lua", {
        Game = setmetatable({createMonster = function(name, pos)
            assert(name == "Demon" and Tile(pos))
            demons = demons + 1
        end}, {__index = Game}),
        MoveEvent = function()
            trap = {type = function() end, aid = function() end, register = function() end}
            return trap
        end,
        addEvent = function(_, delay) timer = delay end,
    })
    local parchment = lookup(33063,31624,15,2819)
    assert(parchment:getActionId() == 60999)
    assert(trap.onRemoveItem(parchment, nil, Position(33063,31624,15)))
    assert(demons == 4 and timer == 7200000 and parchment:getActionId() == 0)
    parchment:setActionId(60999)
    print("EDRON_CHECK Parchment Room: four trap positions and cooldown verified")

    player.addItemEx = function(_, bag)
        assert(bag:getId() == 2853 and bag:getSize() == 5)
        local keyFound = false
        for index = 0, bag:getSize() - 1 do
            local item = bag:getItem(index)
            if item:getId() == 2972 and item:getActionId() == 6010 then
                keyFound = true
            end
        end
        assert(keyFound)
        grants = grants + 1
        return RETURNVALUE_NOERROR
    end
    local chest = lookup(33063,31624,15,2474)
    local before = grants
    assert(parchmentActions[3004].onUse(player, chest))
    assert(parchmentActions[3004].onUse(player, chest))
    assert(grants == before + 1)
    print("EDRON_CHECK Parchment Room: bag and key 6010 verified")
    return true
end

probe:register()
