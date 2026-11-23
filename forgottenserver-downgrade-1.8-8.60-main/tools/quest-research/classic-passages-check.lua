-- Temporary startup probe for the isolated server.
local probe = GlobalEvent("ClassicPassagesCheck")

function probe.onStartup()
    local actions = {}
    local environment = setmetatable({
        Action = function()
            local function record(self, id) actions[id] = self end
            return {aid = record, uid = record, register = function() end}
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
    return true
end
probe:register()
