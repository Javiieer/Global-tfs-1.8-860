local closedLever = 2772
local openLever = 2773
local behemothEntrance = {}
for x = 33295, 33299 do
    behemothEntrance[#behemothEntrance + 1] = Position(x, 31677, 15)
end

local behemoth = Action()
function behemoth.onUse(player, lever)
    if lever:getId() ~= closedLever or lever:getPosition() ~= Position(33290, 31715, 12) then
        return false
    end

    local rocks = {}
    for _, position in ipairs(behemothEntrance) do
        local tile = Tile(position)
        if not tile then
            player:sendCancelMessage("The passage is unavailable.")
            return true
        end
        local rock = tile:getItemById(1791)
        if rock then
            rocks[#rocks + 1] = rock
        end
    end

    for _, rock in ipairs(rocks) do
        rock:remove()
    end
    lever:transform(openLever)
    return true
end
behemoth:uid(2007)
behemoth:register()

local stonePosition = Position(33314, 31575, 15)
local portalPosition = Position(33316, 31574, 15)
local portalDestination = Position(33322, 31592, 14)
local stoneId = 1842
local portalId = 1949

local demonHelmet = Action()
function demonHelmet.onUse(player, lever)
    if lever:getPosition() ~= Position(33330, 31574, 15) then
        return false
    end

    local stoneTile = Tile(stonePosition)
    local portalTile = Tile(portalPosition)
    if not stoneTile or not portalTile or not Tile(portalDestination) then
        player:sendCancelMessage("The passage is unavailable.")
        return true
    end

    local stone = stoneTile:getItemById(stoneId)
    local portal = portalTile:getItemById(portalId)
    if lever:getId() == closedLever then
        if portal then
            player:sendCancelMessage("The portal tile is already occupied.")
            return true
        end

        portal = Game.createItem(portalId, 1, portalPosition)
        if not portal then
            player:sendCancelMessage("The portal could not be created.")
            return true
        end
        if not portal:isTeleport() or not portal:setDestination(portalDestination) then
            portal:remove()
            player:sendCancelMessage("The portal could not be configured.")
            return true
        end
        if stone and not stone:remove() then
            portal:remove()
            player:sendCancelMessage("The stone could not be removed.")
            return true
        end
        lever:transform(openLever)
        portalPosition:sendMagicEffect(CONST_ME_TELEPORT)
        return true
    end

    if lever:getId() ~= openLever or (portal and portal:getDestination() ~= portalDestination) then
        return false
    end
    if not stone and not Game.createItem(stoneId, 1, stonePosition) then
        player:sendCancelMessage("The stone could not be restored.")
        return true
    end
    if portal then
        portal:remove()
    end
    lever:transform(closedLever)
    portalPosition:sendMagicEffect(CONST_ME_POFF)
    return true
end
demonHelmet:uid(2005)
demonHelmet:register()

local orcLeverPosition = Position(33172, 31896, 8)
local orcPassagePosition = Position(33172, 31897, 8)

local orcs = Action()
function orcs.onUse(player, lever)
    if lever:getPosition() ~= orcLeverPosition or not lever:isLoadedFromMap() then
        return false
    end
    if lever:getId() == openLever then
        player:sendCancelMessage("The passage is already open.")
        return true
    end
    if lever:getId() ~= closedLever then
        return false
    end

    local tile = Tile(orcPassagePosition)
    local rock = tile and tile:getItemById(1791)
    if not rock or not rock:isLoadedFromMap() or not lever:transform(openLever) then
        player:sendCancelMessage("The passage is unavailable.")
        return true
    end
    if not rock:remove() then
        lever:transform(closedLever)
        player:sendCancelMessage("The passage is unavailable.")
    end
    return true
end
orcs:uid(9192)
orcs:register()
