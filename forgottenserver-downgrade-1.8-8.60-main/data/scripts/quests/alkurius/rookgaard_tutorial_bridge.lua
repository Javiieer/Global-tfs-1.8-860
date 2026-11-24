local showTutorialHint = dofile("data/lib/rookgaard_tutorial_hints.lua")
local bridge = MoveEvent()
local required = {
    {"santiago", 13, "Finish Santiago's lesson before crossing into Rookgaard."},
    {"zirella", 8, "Help Zirella before crossing into Rookgaard."},
    {"carlos", 7, "Sell meat or ham to Carlos before crossing into Rookgaard."},
}

function bridge.onStepIn(creature, item, position, fromPosition)
    local player = creature:isPlayer() and creature
    local town = player and player:getTown()
    if not town or town:getId() ~= 22 or fromPosition.y <= position.y then
        return true
    end

    local tutorial = player:questKV("the-beginning")
    for _, step in ipairs(required) do
        if (tutorial:scoped(step[1]):get("greeting") or 0) < step[2] then
            player:teleportTo(fromPosition, true)
            player:sendTextMessage(MESSAGE_INFO_DESCR, step[3])
            return true
        end
    end

    if position.y == 32252 then
        local rookgaard = Town(6)
        if rookgaard then
            local carlos = tutorial:scoped("carlos")
            carlos:set("greeting", 8)
            carlos:set("journal", 7)
            player:setTown(rookgaard)
            showTutorialHint(player, "village")
        end
    end
    return true
end

bridge:type("stepin")
for x = 32072, 32077 do
    bridge:position(Position(x, 32256, 6), Position(x, 32252, 6))
end
bridge:register()
