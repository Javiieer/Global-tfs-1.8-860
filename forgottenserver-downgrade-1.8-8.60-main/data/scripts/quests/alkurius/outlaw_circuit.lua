local upperLever = Position(32594, 32212, 9)
local lowerLever = Position(32616, 32222, 10)
local tray = Position(32594, 32214, 9)
local receiver = Position(32613, 32220, 10)
local orcPassage = Position(32604, 32216, 9)
local barrelSlot = Position(32614, 32209, 10)
local rewardPassage = Position(32614, 32205, 10)
local movableStone = Position(32614, 32206, 10)
local burnPosition = Position(32615, 32221, 10)

local ringId, barrelId, fireId = 3050, 2523, 2118

local upper = Action()
function upper.onUse(player, lever)
    if lever:getPosition() ~= upperLever then return false end
    local source, target = Tile(tray), Tile(receiver)
    local ring = source and source:getItemById(ringId)
    local wallTile = Tile(orcPassage)
    local wall = wallTile and wallTile:getItemById(1271)
    if not wall or lever:getId() ~= 2772 or not target or target:getItemById(ringId) then
        player:sendCancelMessage("The ring mechanism is already active.")
        return true
    end
    if not ring then
        player:sendCancelMessage("Place a Power Ring on the tray.")
        return true
    end

    if not lever:transform(2773) then return true end
    if not ring:moveTo(target) then
        lever:transform(2772)
        return true
    end
    if not wall:remove() then
        ring:moveTo(source)
        lever:transform(2772)
        return true
    end
    tray:sendMagicEffect(CONST_ME_TELEPORT)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "The Power Ring has been sent to the burner.")
    return true
end
upper:uid(3401)
upper:register()

local burner = Action()
function burner.onUse(player, lever)
    if lever:getPosition() ~= lowerLever then return false end
    local target = Tile(receiver)
    local ring = target and target:getItemById(ringId)
    local wallTile = Tile(rewardPassage)
    local wall = wallTile and wallTile:getItemById(1270)
    local stoneTile = Tile(movableStone)
    local stone = stoneTile and stoneTile:getItemById(1791)
    if not wall or lever:getId() ~= 2772 then
        player:sendCancelMessage("The burner has already been activated.")
        return true
    end
    if not ring then
        player:sendCancelMessage("The burner needs a Power Ring.")
        return true
    end
    local barrelTile = Tile(barrelSlot)
    if not barrelTile or not barrelTile:getItemById(barrelId) then
        player:sendCancelMessage("Place the correct barrel in the passage.")
        return true
    end
    local burnTile = Tile(burnPosition)
    if not stone or not burnTile then
        player:sendCancelMessage("The passage mechanism is incomplete.")
        return true
    end

    if not lever:transform(2773) then return true end
    if not stone:transform(1270) then
        lever:transform(2772)
        return true
    end
    if not wall:remove() then
        stone:transform(1791)
        lever:transform(2772)
        return true
    end
    if not ring:remove() then
        Game.createItem(1270, 1, rewardPassage)
        stone:transform(1791)
        lever:transform(2772)
        return true
    end

    -- The receiver already carries a fire field in the converted map.
    for _, tile in ipairs({target, burnTile}) do
        if not tile:getItemByType(ITEM_TYPE_MAGICFIELD) then
            Game.createItem(fireId, 1, tile:getPosition())
        end
    end
    player:sendTextMessage(MESSAGE_INFO_DESCR, "The burner opens the passage.")
    return true
end
burner:uid(3402)
burner:register()
