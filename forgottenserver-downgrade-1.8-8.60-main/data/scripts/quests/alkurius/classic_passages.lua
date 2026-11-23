local function registerPassage(selector, id, leverPosition, obstaclePosition, obstacleId)
    local action = Action()
    function action.onUse(player, lever)
        if lever:getPosition() ~= leverPosition then return false end
        local tile = Tile(obstaclePosition)
        if not tile then return false end

        local obstacle = tile:getItemById(obstacleId)
        if lever:getId() == 2772 then
            if obstacle and not obstacle:remove() then return false end
            lever:transform(2773)
        elseif lever:getId() == 2773 then
            if not obstacle then
                if tile:getCreatureCount() > 0 then
                    player:sendCancelMessage("The passage is occupied.")
                    return true
                end
                if not Game.createItem(obstacleId, 1, obstaclePosition) then return false end
            end
            lever:transform(2772)
        else
            return false
        end
        return true
    end
    action[selector](action, id)
    action:register()
end

registerPassage("aid", 5638, Position(32148,32105,11), Position(32145,32101,11), 1791)
registerPassage("uid", 50023, Position(32573,32121,7), Position(32566,32119,7), 1270)
