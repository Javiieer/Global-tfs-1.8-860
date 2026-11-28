local platePositions = {
    Position(33190, 31629, 13),
    Position(33191, 31629, 13),
}
local wallPositions = {
    Position(33210, 31630, 13),
    Position(33211, 31630, 13),
    Position(33212, 31630, 13),
}

local wallId = 1295
local wallOpen = false

local function closeWall()
    for _, position in ipairs(wallPositions) do
        if Tile(position):getCreatureCount() > 0 then
            addEvent(closeWall, 1000)
            return
        end
    end

    for _, position in ipairs(wallPositions) do
        if not Tile(position):getItemById(wallId) then
            if not Game.createItem(wallId, 1, position) then
                addEvent(closeWall, 1000)
                return
            end
        end
    end
    wallOpen = false
end

local function hasPlayer(position)
    local tile = Tile(position)
    for _, creature in ipairs(tile and tile:getCreatures() or {}) do
        if creature:isPlayer() then
            return true
        end
    end
    return false
end

local plates = MoveEvent()
function plates.onStepIn(creature)
    if wallOpen or not creature:isPlayer() then
        return true
    end

    for _, position in ipairs(platePositions) do
        if not hasPlayer(position) then
            return true
        end
    end

    local walls = {}
    for _, position in ipairs(wallPositions) do
        local tile = Tile(position)
        local wall = tile and tile:getItemById(wallId)
        if not wall then
            return true
        end
        walls[#walls + 1] = wall
    end

    wallOpen = true
    for _, wall in ipairs(walls) do
        wall:remove()
    end
    addEvent(closeWall, 5 * 60 * 1000)
    return true
end

plates:type("stepin")
plates:position(platePositions[1], platePositions[2])
plates:register()
