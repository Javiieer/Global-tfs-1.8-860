local actionId = 5643
local leverPositions = {Position(32098, 32204, 8), Position(32104, 32204, 8)}
local bridgeTiles = {
    {position = Position(32099, 32205, 8), groundId = 352, edgeId = 4634},
    {position = Position(32100, 32205, 8), groundId = 4610},
    {position = Position(32101, 32205, 8), groundId = 351, edgeId = 4636},
}
local bridgeId = 5770
local raisedLeverId, loweredLeverId = 2772, 2773

local bridge = Action()

function bridge.onUse(player, item)
    local position = item:getPosition()
    if position ~= leverPositions[1] and position ~= leverPositions[2] then
        return false
    end

    local levers = {}
    for index, leverPosition in ipairs(leverPositions) do
        local tile = Tile(leverPosition)
        local lever = tile and (tile:getItemById(loweredLeverId) or tile:getItemById(raisedLeverId))
        if not lever or lever:getActionId() ~= actionId then
            return false
        end
        levers[index] = lever
    end

    local grounds = {}
    local edges = {}
    local raising
    for index, segment in ipairs(bridgeTiles) do
        local tile = Tile(segment.position)
        local ground = tile and tile:getGround()
        local groundId = ground and ground:getId()
        local isBridge = groundId == bridgeId
        if (not isBridge and groundId ~= segment.groundId) or (raising ~= nil and raising ~= isBridge) then
            return false
        end
        if isBridge and tile:getTopCreature() then
            player:sendCancelMessage("The bridge is occupied.")
            return true
        end
        if segment.edgeId then
            local edge = tile:getItemById(segment.edgeId)
            if isBridge == (edge ~= nil) then
                return false
            end
            edges[index] = edge
        end
        grounds[index] = ground
        raising = isBridge
    end

    for index, segment in ipairs(bridgeTiles) do
        if edges[index] then
            edges[index]:remove()
        end
        grounds[index]:transform(raising and segment.groundId or bridgeId)
        if raising and segment.edgeId then
            Game.createItem(segment.edgeId, 1, segment.position)
        end
    end
    for _, lever in ipairs(levers) do
        lever:transform(raising and raisedLeverId or loweredLeverId)
    end
    return true
end

bridge:aid(actionId)
bridge:register()
