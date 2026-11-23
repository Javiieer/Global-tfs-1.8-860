-- Temporary startup probe for the isolated server.
local probe = GlobalEvent("ClassicPassagesCheck")

function probe.onStartup()
    local actions = {}
    local setup = {}
    local environment = setmetatable({
        Action = function()
            local function record(self, id) actions[id] = self end
            return {aid = record, uid = record, register = function() end}
        end,
        GlobalEvent = function(name)
            setup[name] = {register = function() end}
            return setup[name]
        end,
    }, {__index = _G})
    local chunk
    local path = "data/scripts/quests/alkurius/classic_passages.lua"
    if setfenv then
        chunk = assert(loadfile(path))
        setfenv(chunk, environment)
    else
        chunk = assert(loadfile(path, "t", environment))
    end
    chunk()

    local cases = {
        {id = 5638, lever = Position(32148,32105,11), barrier = Position(32145,32101,11), item = 1791},
        {id = 50023, lever = Position(32573,32121,7), barrier = Position(32566,32119,7), item = 1270},
    }
    local player = {sendCancelMessage = function(_, text) error(text) end}
    for _, case in ipairs(cases) do
        local success, reason = pcall(function()
            local tile = assert(Tile(case.barrier), "barrier tile missing")
            local lever = assert(Tile(case.lever):getItemById(2772), "lever missing")
            assert(lever:getActionId() == case.id or lever:getUniqueId() == case.id, "selector mismatch")
            assert(tile:getItemById(case.item), "barrier missing")
            assert(actions[case.id].onUse(player, lever), "opening rejected")
            assert(lever:getId() == 2773 and not tile:getItemById(case.item), "opening not applied")
            assert(actions[case.id].onUse(player, lever), "closing rejected")
            assert(lever:getId() == 2772 and tile:getItemById(case.item), "closing not applied")
        end)
        print("PASSAGE_CHECK " .. case.id .. " " .. (success and "opened and restored" or tostring(reason)))
    end

    local katanaOk, katanaError = pcall(function()
        local door = assert(Tile(Position(32177,32148,11)), "Katana door tile missing")
        local lever = assert(Tile(Position(32182,32145,11)):getItemById(2773), "Katana lever missing")
        assert(lever:getActionId() == 5637, "Katana action ID mismatch")
        assert(door:getItemById(5107), "Katana closed door missing")
        assert(actions[5637].onUse(player, lever), "Katana opening rejected")
        assert(door:getItemById(5108) and lever:getId() == 2772, "Katana opening not applied")
        assert(actions[5637].onUse(player, lever), "Katana closing rejected")
        assert(door:getItemById(5107) and lever:getId() == 2773, "Katana closing not applied")
    end)
    print("PASSAGE_CHECK 5637 " .. (katanaOk and "opened and restored" or tostring(katanaError)))
    local lockOk, lockError = pcall(function()
        assert(setup.RookgaardQuestKeyDoors.onStartup(), "Rookgaard lock initialization failed")
        local bear = Tile(Position(32145,32100,11)):getItemById(1631)
        local katana = Tile(Position(32179,32149,10)):getItemById(5106)
        assert(bear and bear:getActionId() == 4601, "Bear Room door not locked")
        assert(katana and katana:getActionId() == 4603, "Katana door not locked")
    end)
    print("PASSAGE_CHECK rook-key-doors " .. (lockOk and "started locked with action IDs" or tostring(lockError)))
    local pickOk, pickError = pcall(function()
        local position = Position(32149,32110,11)
        local tile = assert(Tile(position), "Bear Room mud tile missing")
        local mud = assert(tile:getGround(), "Bear Room mud missing")
        assert(mud:getId() == 355 and mud:getActionId() == 104, "Bear Room mud selector mismatch")
        assert(onUsePick(player, nil, position, mud, Position(32149,32110,11), false), "Bear Room pick rejected")
        local hole = tile:getGround()
        assert(hole and hole:getId() == 394, "Bear Room pick did not open hole")
        assert(hole:transform(355), "Bear Room mud restoration failed")
        tile:getGround():removeAttribute(ITEM_ATTRIBUTE_DURATION)
    end)
    print("PASSAGE_CHECK bear-pick " .. (pickOk and "opened hidden hole" or tostring(pickError)))
    for _, key in ipairs({
        {position = Position(32176,32132,9), containerId = 4240, uid = 64110, id = 2969, aid = 4603},
        {position = Position(32150,32112,12), containerId = 2472, uid = 64113, id = 2970, aid = 4601},
    }) do
        local keyOk, keyError = pcall(function()
            local tile = assert(Tile(key.position), "key tile missing")
            local container = assert(tile:getItemById(key.containerId), "key container missing")
            assert(container:getUniqueId() == key.uid and container:isContainer(), "key container mismatch")
            local original = assert(container:getItem(0), "key template missing")
            local clone = assert(original:clone(), "key cloning failed")
            local sameKey = clone:getId() == key.id and clone:getActionId() == key.aid
            clone:remove()
            assert(sameKey, "key ID or action ID lost")
        end)
        print("PASSAGE_CHECK " .. key.uid .. " " .. (keyOk and "key cloned with action ID" or tostring(keyError)))
    end

    local success, reason = pcall(function()
        local senjaSetup = setup.AlawarVaultWalls
        local position = Position(32180, 31633, 8)
        local tile = assert(Tile(position))
        local lever = assert(tile:getItemById(2772), "Senja lever missing")
        assert(lever:getActionId() == 4210, "Senja action ID mismatch")
        assert(senjaSetup.onStartup(), "Senja wall initialization failed")
        for x = 32186, 32189 do
            local wall = assert(Tile(Position(x, 31626, 8)):getItemById(2128), "Senja wall missing")
            assert(not wall:hasAttribute(ITEM_ATTRIBUTE_DURATION), "Senja wall still decays")
        end
        assert(actions[4210].onUse(player, lever), "Senja opening rejected")
        assert(not tile:getItemById(2772), "Senja lever still present")
        for x = 32186, 32189 do
            local wall = Position(x, 31626, 8)
            assert(not Tile(wall):getItemById(2128), "Senja wall still present")
        end
        local restored = assert(Game.createItem(2772, 1, position), "Senja lever restoration failed")
        restored:setActionId(4210)
        assert(senjaSetup.onStartup(), "Senja wall restoration failed")
    end)
    print("PASSAGE_CHECK 4210 " .. (success and "removed four walls and consumed lever" or tostring(reason)))
    return true
end
probe:register()
