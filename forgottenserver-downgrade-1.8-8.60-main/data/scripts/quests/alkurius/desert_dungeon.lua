local ritual = {
    {stand = Position(32677, 32089, 8), altar = Position(32679, 32089, 8),
     goal = Position(32671, 32071, 8), offering = 648, vocation = 1},
    {stand = Position(32669, 32089, 8), altar = Position(32667, 32089, 8),
     goal = Position(32673, 32071, 8), offering = 3585, vocation = 2},
    {stand = Position(32673, 32085, 8), altar = Position(32673, 32083, 8),
     goal = Position(32670, 32071, 8), offering = 3349, vocation = 3},
    {stand = Position(32673, 32093, 8), altar = Position(32673, 32094, 8),
     goal = Position(32672, 32071, 8), offering = 3264, vocation = 4},
}
local leverPosition = Position(32673, 32086, 8)
local lever = Action()

function lever.onUse(player, switch)
    local switchId = switch:getId()
    if switch:getPosition() ~= leverPosition or (switchId ~= 2772 and switchId ~= 2773) then
        return false
    end

    local participants = {}
    local offerings = {}
    for index, station in ipairs(ritual) do
        local stand = Tile(station.stand)
        local altar = Tile(station.altar)
        local goal = Tile(station.goal)
        local creature = stand and stand:getTopCreature()
        local member = creature and creature:getPlayer()
        if not member or member:getLevel() < 20 or member:getVocation():getBase():getId() ~= station.vocation then
            player:sendCancelMessage("You need a level 20 player of each classic vocation on the correct tile.")
            return true
        end

        local offering = altar and altar:getItemById(station.offering)
        if not offering then
            player:sendCancelMessage("An altar is missing its offering.")
            return true
        end
        if not goal or goal:queryAdd(member) ~= RETURNVALUE_NOERROR then
            player:sendCancelMessage("The destination is obstructed.")
            return true
        end

        participants[index] = member
        offerings[index] = offering
    end

    for index, member in ipairs(participants) do
        if not member:teleportTo(ritual[index].goal) then
            for moved = index - 1, 1, -1 do
                participants[moved]:teleportTo(ritual[moved].stand)
            end
            player:sendCancelMessage("The group could not enter the room.")
            return true
        end
    end

    for index, offering in ipairs(offerings) do
        offering:remove(1)
        ritual[index].goal:sendMagicEffect(CONST_ME_TELEPORT)
    end
    switch:transform(switchId == 2772 and 2773 or 2772)
    return true
end

lever:uid(1912)
lever:register()
