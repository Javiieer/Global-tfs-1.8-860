local holdPosition = Position(32770, 32282, 10)
local gatePosition = Position(32771, 32297, 10)
local chestPosition = Position(32771, 32298, 10)
local gateId, chestId, chestAid = 389, 2472, 57080
local redBagId = 2859
local loot = {
    {3053, 1}, -- time ring
    {3035, 5}, -- platinum coins
    {3083, 150}, -- garlic necklace charges
    {3059, 1}, -- spellbook
    {2949, 1}, -- lyre
}
local enabled = false

local startup = GlobalEvent("OrnamentedShieldPassage")
function startup.onStartup()
    local gate, destination = Tile(gatePosition), Tile(chestPosition)
    if not Tile(holdPosition) or not gate or not gate:getItemById(gateId)
        or not destination or destination:getItemById(chestId) then
        return true
    end

    local chest = Game.createItem(chestId, 1, chestPosition)
    if not chest then return false end
    if not chest:setActionId(chestAid) then
        chest:remove()
        return false
    end
    enabled = true
    return true
end
startup:register()

local hold = MoveEvent()
function hold.onStepIn(creature)
    if enabled and creature:isPlayer() and creature:getInstanceId() == 0 then
        local gate = Tile(gatePosition):getItemById(gateId)
        if gate then gate:remove() end
    end
    return true
end
hold:type("stepin")
hold:position(holdPosition)
hold:register()

local release = MoveEvent()
function release.onStepOut(creature)
    if not enabled then return true end
    local gate = Tile(gatePosition)
    if gate:getItemById(gateId) then return true end

    for _, holder in ipairs(Tile(holdPosition):getCreatures() or {}) do
        if holder:getId() ~= creature:getId() and holder:isPlayer() and holder:getInstanceId() == 0 then
            return true
        end
    end
    -- Let a player finish crossing, even if the scout on the plate leaves first.
    -- Monsters must not hold this gate open after the helper has left.
    for _, occupant in ipairs(gate:getCreatures() or {}) do
        if occupant:isPlayer() and occupant:getInstanceId() == 0 and occupant:getId() ~= creature:getId() then
            return true
        end
    end
    Game.createItem(gateId, 1, gatePosition)
    return true
end
release:type("stepout")
release:position(holdPosition, gatePosition)
release:register()

local reward = Action()
function reward.onUse(player, chest)
    if not enabled or chest:getId() ~= chestId or chest:getPosition() ~= chestPosition then
        return false
    end
    local progress = player:questKV("ornamented-shield")
    if progress:get("cooperative-reward") then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end
    local bag = Game.createItem(redBagId, 1)
    if not bag then return false end
    for _, entry in ipairs(loot) do
        if not bag:addItem(entry[1], entry[2]) then
            bag:remove()
            return false
        end
    end
    local result = player:addItemEx(bag)
    if result ~= RETURNVALUE_NOERROR then
        bag:remove()
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end
    progress:set("cooperative-reward", true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found a red bag.")
    return true
end
reward:aid(chestAid)
reward:register()
