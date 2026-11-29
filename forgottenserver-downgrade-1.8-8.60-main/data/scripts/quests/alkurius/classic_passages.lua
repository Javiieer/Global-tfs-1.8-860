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

local torchLeverPosition = Position(32094, 32170, 8)
local torchGatePosition = Position(32095, 32169, 8)
local torchGateWall = 1271
local torchLeverAid = 5642

local torchSetup = GlobalEvent("RookgaardTorchPassage")
function torchSetup.onStartup()
    local chestTile = Tile(Position(32092, 32162, 8))
    local chest = chestTile and chestTile:getItemById(2472)
    if not chest or chest:getUniqueId() ~= 64100 then return true end

    local gateTile = Tile(torchGatePosition)
    local leverTile = Tile(torchLeverPosition)
    if not gateTile or not leverTile or not gateTile:getItemById(5099) then return false end

    local openLever = leverTile:getItemById(2773)
    if openLever and openLever:getActionId() == torchLeverAid then return true end

    local lever = leverTile:getItemById(2772)
    if lever and lever:getActionId() ~= torchLeverAid then return false end
    if not gateTile:getItemById(torchGateWall) and not Game.createItem(torchGateWall, 1, torchGatePosition) then
        return false
    end
    if not lever then
        lever = Game.createItem(2772, 1, torchLeverPosition)
        if not lever then return false end
        lever:setActionId(torchLeverAid)
    end
    return true
end

torchSetup:register()

local torchLever = Action()
function torchLever.onUse(player, lever)
    if lever:getPosition() ~= torchLeverPosition then return false end
    if lever:getId() == 2773 then return true end
    if lever:getId() ~= 2772 then return false end

    local gateTile = Tile(torchGatePosition)
    if not gateTile then return false end
    local wall = gateTile:getItemById(torchGateWall)
    if wall and not wall:remove() then return false end
    lever:transform(2773)
    torchGatePosition:sendMagicEffect(CONST_ME_POFF)
    return true
end

torchLever:aid(torchLeverAid)
torchLever:register()

local katanaLeverPosition = Position(32182, 32145, 11)
local katanaDoorPosition = Position(32177, 32148, 11)
local katanaLever = Action()

function katanaLever.onUse(player, lever)
    if lever:getPosition() ~= katanaLeverPosition or (lever:getId() ~= 2772 and lever:getId() ~= 2773) then
        return false
    end
    local tile = Tile(katanaDoorPosition)
    if not tile then return false end

    local closedDoor = tile:getItemById(5107)
    if closedDoor then
        if not closedDoor:transform(5108) then return false end
        lever:transform(2772)
        return true
    end

    local openDoor = tile:getItemById(5108)
    if not openDoor then return false end
    if tile:getCreatureCount() > 0 then
        player:sendCancelMessage("The passage is occupied.")
        return true
    end
    if not openDoor:transform(5107) then return false end
    lever:transform(2773)
    return true
end

katanaLever:aid(5637)
katanaLever:register()

local classicQuestKeyDoors = GlobalEvent("ClassicQuestKeyDoors")
function classicQuestKeyDoors.onStartup()
    for _, entry in ipairs({
        {position = Position(32145, 32100, 11), aid = 4601, closed = 1632, locked = 1631},
        {position = Position(32179, 32149, 10), aid = 4603, closed = 5107, locked = 5106},
        {position = Position(32035, 31642, 8), aid = 4503, closed = 7043, locked = 7042},
        {position = Position(32107, 31568, 9), aid = 4502, closed = 7034, locked = 7033},
        {position = Position(32108, 31568, 9), aid = 4502, closed = 7034, locked = 7033},
        {position = Position(32400, 31788, 8), aid = 3520, closed = 6249, locked = 6248},
        {position = Position(32400, 31789, 8), aid = 3520, closed = 6249, locked = 6248},
        {position = Position(32398, 31804, 8), aid = 3520, closed = 6249, locked = 6248},
        {position = Position(33211, 31634, 13), aid = 6010, closed = 5098, locked = 5097},
        {position = Position(32675, 31649, 10), aid = 3012, closed = 5098, locked = 5097},
    }) do
        local tile = Tile(entry.position)
        local door = tile and tile:getItemById(entry.closed)
        if door and door:getActionId() == entry.aid then
            door:transform(entry.locked)
        end
    end
    return true
end
classicQuestKeyDoors:register()

local senjaLeverPosition = Position(32180, 31633, 8)
local senjaWallId = 2128
local senjaLever = Action()

local senjaSetup = GlobalEvent("AlawarVaultWalls")
function senjaSetup.onStartup()
    local leverTile = Tile(senjaLeverPosition)
    local lever = leverTile and leverTile:getItemById(2772)
    if not lever or lever:getActionId() ~= 4210 then return true end

    for x = 32186, 32189 do
        local position = Position(x, 31626, 8)
        local tile = Tile(position)
        local original = tile and tile:getItemById(2129)
        local wall = tile and tile:getItemById(senjaWallId)
        if not wall then wall = Game.createItem(senjaWallId, 1, position) end
        if not wall then return false end
        wall:removeAttribute(ITEM_ATTRIBUTE_DURATION)
        if original then original:remove() end
    end
    return true
end
senjaSetup:register()

function senjaLever.onUse(player, lever)
    if lever:getPosition() ~= senjaLeverPosition or lever:getId() ~= 2772 then return false end

    for x = 32186, 32189 do
        local tile = Tile(Position(x, 31626, 8))
        local wall = tile and tile:getItemById(senjaWallId)
        if wall then
            if not wall:remove() then return false end
            tile:getPosition():sendMagicEffect(CONST_ME_POFF)
        end
    end

    return lever:remove()
end

senjaLever:aid(4210)
senjaLever:register()
