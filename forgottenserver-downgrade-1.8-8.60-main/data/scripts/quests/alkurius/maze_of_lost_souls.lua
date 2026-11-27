local leverPosition = Position(32528, 31724, 10)
local entrancePosition = Position(32483, 31633, 9)
local closedGround, openGround = 355, 385
local readyLever, pulledLever = 2772, 2773

local function entranceGround()
    local tile = Tile(entrancePosition)
    return tile and tile:getGround()
end

local entrance = GlobalEvent("ClassicMazeOfLostSoulsEntrance")
function entrance.onStartup()
    local ground = entranceGround()
    local tile = Tile(leverPosition)
    local lever = tile and tile:getItemById(pulledLever)
    if ground and ground:getId() == openGround and lever then
        ground:transform(closedGround)
        lever:transform(readyLever)
    end
    return true
end
entrance:register()

local switch = Action()
function switch.onUse(player, lever)
    local ground = entranceGround()
    if not ground or lever:getPosition() ~= leverPosition then
        return false
    end

    local groundId, leverId = ground:getId(), lever:getId()
    if groundId ~= closedGround and groundId ~= openGround then
        return false
    end
    if leverId == pulledLever then
        lever:transform(readyLever)
        return true
    end
    if leverId ~= readyLever then
        return false
    end

    if groundId == closedGround then
        ground:transform(openGround)
        entrancePosition:sendMagicEffect(CONST_ME_POFF)
    end
    lever:transform(pulledLever)
    return true
end
switch:position(leverPosition)
switch:register()
