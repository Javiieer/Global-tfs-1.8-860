local showTutorialHint = dofile("data/lib/rookgaard_tutorial_hints.lua")
local beachTrail = {
    Position(31980, 32279, 7),
    Position(31988, 32278, 7),
    Position(31996, 32277, 7),
    Position(32000, 32278, 7),
    Position(32007, 32278, 7),
    Position(32012, 32276, 7),
    Position(32016, 32274, 7),
    Position(32020, 32272, 7),
    Position(32024, 32273, 7),
}
local hillTrail = {
    Position(32027, 32273, 6),
    Position(32032, 32273, 6),
}

local coatTrail = {Position(32033, 32277, 6), Position(32032, 32276, 5)}
local cellarTrail = {Position(32036, 32277, 6), Position(32033, 32278, 8)}
local zirellaTrail = {Position(32045, 32270, 6), Position(32059, 32270, 7)}
local firewoodTrail = {Position(32060, 32270, 7), Position(32067, 32281, 7), Position(32073, 32276, 7)}
local shovelTrail = {Position(32058, 32266, 6), Position(32059, 32265, 7)}
local ropeTrail = {Position(32067, 32264, 7), Position(32067, 32264, 8)}
local ropeExitTrail = {Position(32067, 32265, 8), Position(32082, 32267, 7)}
local carlosTrail = {Position(32082, 32267, 7)}
local bridgeTrail = {Position(32075, 32257, 7), Position(32075, 32252, 6), Position(32075, 32248, 6)}
local oracleTrail = {Position(32103, 32195, 7), Position(32104, 32190, 6)}

local function getTutorialTrail(player, position)
    local tutorial = player:questKV("the-beginning")
    local santiago = tutorial:scoped("santiago"):get("greeting") or 0
    if santiago == 0 then
        return position.z == 7 and beachTrail or hillTrail, position.z == 7
    end
    if santiago <= 3 and player:getItemCount(3562) == 0 then
        return coatTrail
    end
    if (santiago == 5 or santiago == 6) and player:getItemCount(7882) < 3 then
        return cellarTrail
    end
    if santiago < 13 then
        return hillTrail
    end

    local zirella = tutorial:scoped("zirella"):get("greeting") or 0
    if zirella == 6 then
        return firewoodTrail
    elseif zirella < 8 then
        return zirellaTrail
    end

    local chests = tutorial:scoped("chests")
    if not chests:get("50093") then
        return shovelTrail
    elseif not chests:get("50094") then
        return ropeTrail
    elseif position.z == 8 then
        return ropeExitTrail
    end
    if (tutorial:scoped("carlos"):get("greeting") or 0) < 7 then
        return carlosTrail
    end
    return bridgeTrail
end

local function guideRookgaard(playerId)
    local player = Player(playerId)
    local town = player and player:getTown()
    if not town then return end

    local position = player:getPosition()
    local trail, eastbound
    if town:getId() == 22 then
        trail, eastbound = getTutorialTrail(player, position)
    elseif town:getId() == 6 and player:getVocation():getId() == 0 and player:getLevel() >= 8 then
        trail = oracleTrail
    elseif town:getId() ~= 6 or player:getVocation():getId() ~= 0 then
        return
    end

    for _, waypoint in ipairs(trail or {}) do
        local dx = waypoint.x - position.x
        if waypoint.z == position.z and math.abs(dx) <= 8 and math.abs(waypoint.y - position.y) <= 5
            and (not eastbound or dx >= 0) then
            waypoint:sendMagicEffect(CONST_ME_TUTORIALARROW, {player})
        end
    end
    addEvent(guideRookgaard, 2400, playerId)
end

local levelUp = CreatureEvent("RookgaardOracleHint")

function levelUp.onAdvance(player, skill, oldLevel, newLevel)
    local town = player:getTown()
    if skill == SKILL_LEVEL and oldLevel < 8 and newLevel >= 8 and town and town:getId() == 6
        and player:getVocation():getId() == 0 then
        showTutorialHint(player, "oracle")
    end
    return true
end

levelUp:register()

local login = CreatureEvent("RookgaardTutorialTrail")

function login.onLogin(player)
    local town = player:getTown()
    if town and (town:getId() == 22 or (town:getId() == 6 and player:getVocation():getId() == 0)) then
        player:registerEvent("RookgaardOracleHint")
        addEvent(guideRookgaard, 800, player:getId())
    end
    return true
end

login:register()
