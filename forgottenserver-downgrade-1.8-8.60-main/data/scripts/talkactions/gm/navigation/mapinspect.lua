local talk = TalkAction("/mapinspect")

function talk.onSay(player, words, param)
    if not player:getGroup():getAccess() then return false end

    local position = player:getPosition()
    if param ~= "" then
        local x, y, z = param:match("^%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)%s*$")
        x, y, z = tonumber(x), tonumber(y), tonumber(z)
        if not x or not y or not z or x > 65535 or y > 65535 or z > 15 then
            player:sendCancelMessage("Usage: /mapinspect x,y,z")
            return false
        end
        position = Position(x, y, z)
    end

    local tile = Tile(position)
    if not tile then
        player:sendCancelMessage("Map tile not found.")
        return false
    end

    local header = string.format("MAPINSPECT %d,%d,%d", position.x, position.y, position.z)
    local ground = tile:getGround()
    local items = tile:getItems() or {}
    if ground then table.insert(items, 1, ground) end
    if #items == 0 then
        player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, header .. " empty")
    end
    for _, item in ipairs(items) do
        local instanceId = item:getInstanceId()
        if instanceId == 0 or instanceId == player:getInstanceId() then
            local uniqueId = item:getAttribute(ITEM_ATTRIBUTE_UNIQUEID) or 0
            player:sendTextMessage(MESSAGE_STATUS_CONSOLE_BLUE, string.format(
                "%s | Client ID %d | AID %d | UID %d | %s",
                header, item:getId(), item:getActionId(), uniqueId, item:getName()))
        end
    end
    return false
end

talk:separator(" ")
talk:access(true)
talk:register()
