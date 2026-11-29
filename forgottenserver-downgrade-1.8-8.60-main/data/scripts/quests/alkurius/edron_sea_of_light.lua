local deposit = Position(33031, 31758, 8)
local vegaPedestal = Position(32011, 31709, 7)
local collectorEntry = Position(32017, 31730, 8)
local collectorCaveFrom = Position(31994, 31720, 8)
local collectorCaveTo = Position(32045, 31829, 8)

function TibiaTales.mineSeaOfLightCrystal(player, target, position)
	if position ~= deposit or not target or not target:isItem() or target:getId() ~= 7806 then
		return false
	end
	local storage = Storage.Quest.U8_54.SeaOfLight
	if player:getStorageValue(storage.Questline) ~= 4 then
		player:sendCancelMessage("You do not need to mine this crystal now.")
		return true
	end
	if not player:addItem(9697, 1, false) then
		player:sendCancelMessage("Make room for the crystal first.")
		return true
	end
	player:setStorageValue(storage.Questline, 5)
	player:setStorageValue(storage.Mission2, 2)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You recover a rare crystal from the deposit.")
	position:sendMagicEffect(CONST_ME_BLOCKHIT)
	return true
end

local offering = Action()
function offering.onUse(player, crystal, fromPosition, target, toPosition)
	if toPosition ~= vegaPedestal or not target or not target:isItem()
		or target:getId() ~= 7741 or target:getActionId() ~= 4225 then
		return false
	end
	local storage = Storage.Quest.U8_54.SeaOfLight
	if player:getStorageValue(storage.Questline) ~= 7 or player:getItemCount(9698) == 0 then
		player:sendCancelMessage("Spectulus must give you the carrying device first.")
		return true
	end
	if not player:teleportTo(collectorEntry) then
		player:sendCancelMessage("The passage to the Collector is blocked.")
		return true
	end
	crystal:remove(1)
	player:setStorageValue(storage.Questline, 8)
	player:setStorageValue(storage.Mission3, 2)
	collectorEntry:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
offering:id(9697)
offering:register()

local device = Action()
function device.onUse(player, item, fromPosition, target, toPosition)
	if not target or not target:isItem() or target:getId() ~= 9695
		or not toPosition:isInRange(collectorCaveFrom, collectorCaveTo) then
		return false
	end
	local storage = Storage.Quest.U8_54.SeaOfLight
	if player:getStorageValue(storage.Questline) ~= 8 then
		return false
	end
	item:transform(9699)
	player:setStorageValue(storage.Questline, 9)
	player:setStorageValue(storage.Mission3, 3)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You put the mirror crystal into Spectulus' carrying device.")
	return true
end
device:id(9698)
device:register()
