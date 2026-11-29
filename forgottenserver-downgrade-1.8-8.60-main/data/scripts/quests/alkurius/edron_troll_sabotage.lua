local north = Position(33231, 31759, 2)
local south = Position(33231, 31763, 2)
local vortex = Position(33241, 31772, 8)
local cave = Position(33229, 31771, 9)
local divingHelmets = {[5460] = true, [11585] = true, [13995] = true, [14258] = true}

local function hasMission(player)
	local stage = player:getStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.Questline)
	return stage == 1 or stage == 2
end

local jump = MoveEvent()
function jump.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local destination = position == north and south or north
	if fromPosition == destination then
		return true
	end
	-- Reach the edge from the runway on its own side.
	local runwayY = position == north and north.y - 1 or south.y + 1
	if fromPosition.y ~= runwayY or fromPosition.z ~= position.z then
		return true
	end
	local boots = player:getSlotItem(CONST_SLOT_FEET)
	if not hasMission(player) or not boots or boots:getId() ~= 3079 then
		player:sendCancelMessage("You need Boots of Haste to jump over the gap.")
		player:teleportTo(fromPosition, true)
		return true
	end
	if player:teleportTo(destination, true) then
		player:sendTextMessage(MESSAGE_INFO_DESCR, "You jumped over the gap.")
		destination:sendMagicEffect(CONST_ME_POFF)
	end
	return true
end
jump:type("stepin")
jump:position(north, south)
jump:register()

local current = MoveEvent()
function current.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	local tile = Tile(position)
	if not player or not tile or not tile:getItemById(7804) then
		return true
	end
	local helmet = player:getSlotItem(CONST_SLOT_HEAD)
	if not hasMission(player) or not helmet or not divingHelmets[helmet:getId()] then
		player:sendCancelMessage("You need a diving helmet to enter the underwater passage.")
		player:teleportTo(fromPosition, true)
		return true
	end
	if player:teleportTo(cave, true) then
		cave:sendMagicEffect(CONST_ME_WATERSPLASH)
	end
	return true
end
current:type("stepin")
current:position(vortex)
current:register()
