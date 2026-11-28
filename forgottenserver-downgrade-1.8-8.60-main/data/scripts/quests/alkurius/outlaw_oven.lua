local leverPosition = Position(32614, 32173, 9)
local closedPosition = Position(32623, 32188, 9)
local openPosition = Position(32623, 32189, 9)
local leverStates = {
    [2772] = {source = closedPosition, destination = openPosition, nextId = 2773},
    [2773] = {source = openPosition, destination = closedPosition, nextId = 2772},
}

local action = Action()
function action.onUse(player, lever)
    local state = leverStates[lever:getId()]
    if not state or lever:getPosition() ~= leverPosition then
        return false
    end

    local source, destination = Tile(state.source), Tile(state.destination)
    local oven = source and (source:getItemById(2535) or source:getItemById(2536))
    if not oven or not oven:isLoadedFromMap() then
        player:sendCancelMessage("The oven is out of place.")
        return true
    end
    if not destination or destination:getCreatureCount() ~= 0
        or destination:hasFlag(TILESTATE_BLOCKSOLID) then
        player:sendCancelMessage("Something blocks the oven.")
        return true
    end

    if not oven:moveTo(destination) then
        player:sendCancelMessage("The oven cannot be moved.")
        return true
    end
    if not lever:transform(state.nextId) then
        oven:moveTo(source)
    end
    return true
end

action:uid(3400)
action:register()
