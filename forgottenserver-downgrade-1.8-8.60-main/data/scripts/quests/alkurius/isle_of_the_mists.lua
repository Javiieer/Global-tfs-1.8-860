local mainlandPortal = Position(32831, 32294, 7)
local islandArrival = Position(32858, 32336, 7)

local entry = MoveEvent()
function entry.onStepIn(creature, _, _, fromPosition)
    local player = creature:getPlayer()
    if player and not player:isDruid() and player:getPosition() == islandArrival then
        player:teleportTo(fromPosition, false)
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Only druids can enter the Isle of the Mists.")
    end
    return true
end
entry:type("stepin")
entry:position(mainlandPortal)
entry:register()
