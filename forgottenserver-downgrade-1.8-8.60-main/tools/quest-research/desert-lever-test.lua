-- Run via LuaJIT with the Desert Dungeon action path as the first argument.
local objects = {}
local events = {}
local positions = {}
local function noop() end
function Position(x, y, z)
    local key = x .. "," .. y .. "," .. z
    if not positions[key] then positions[key] = {sendMagicEffect = noop} end
    return positions[key]
end
function Tile(position) return objects[position] end
function Action()
    return {
        uid = function(self, uid) events[uid] = self end,
        register = noop,
    }
end
RETURNVALUE_NOERROR = 1

local stations = {
    {32677,32089,32679,32089,32671,648},
    {32669,32089,32667,32089,32673,3585},
    {32673,32085,32673,32083,32670,3349},
    {32673,32093,32673,32094,32672,3264},
}
local moved, consumed, state, errors = {}, 0, 2772, 0
local options = {vocations = {1,2,3,4}, level = 100}
local player = {sendCancelMessage = function() errors = errors + 1 end}
local switch = {
    getId = function() return state end,
    getPosition = function() return Position(32673,32086,8) end,
    transform = function(_, id) state = id end,
}

for index, station in ipairs(stations) do
    local stand = Position(station[1],station[2],8)
    local altar = Position(station[3],station[4],8)
    local goal = Position(station[5],32071,8)
    local member = {
        getPlayer = function(self) return self end,
        getLevel = function() return options.level end,
        getVocation = function()
            return {getBase = function()
                return {getId = function() return options.vocations[index] end}
            end}
        end,
        teleportTo = function(_, pos)
            if options.fail == index and pos == goal then return false end
            moved[index] = pos
            return true
        end,
    }
    objects[stand] = {getTopCreature = function() return member end}
    objects[altar] = {getItemById = function(_, id)
        assert(id == station[6])
        if options.missing == index then return nil end
        return {remove = function(_, count) consumed = consumed + count; return true end}
    end}
    objects[goal] = {queryAdd = function() return RETURNVALUE_NOERROR end}
end

assert(loadfile(arg[1]))()
local use = assert(events[1912]).onUse
options.level = 19
assert(use(player, switch) and errors == 1 and consumed == 0 and next(moved) == nil)
options.level = 20
options.vocations[3] = 4
assert(use(player, switch) and errors == 2 and consumed == 0 and next(moved) == nil)
options.vocations[3] = 3
options.missing = 4
assert(use(player, switch) and errors == 3 and consumed == 0 and next(moved) == nil)
options.missing = nil
options.fail = 3
assert(use(player, switch) and errors == 4 and consumed == 0)
assert(moved[1] == Position(32677,32089,8) and moved[2] == Position(32669,32089,8))
assert(state == 2772)
options.fail = nil
assert(use(player, switch) and state == 2773 and consumed == 4)
for index, station in ipairs(stations) do
    assert(moved[index] == Position(station[5],32071,8))
end
print("DESERT_CHECK OK: level, vocation, missing offering, failed move rollback, four-player success")
