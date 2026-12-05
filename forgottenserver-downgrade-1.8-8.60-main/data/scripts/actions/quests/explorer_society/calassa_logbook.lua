-- Explorer Society: recover the damaged logbook in Calassa.
local calassaLogbook = Action()

function calassaLogbook.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U7_6.ExplorerSociety
	if player:getStorageValue(quest.CalassaQuest) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The box is empty.")
		return true
	end

	local logbook = Game.createItem(6124, 1)
	if not logbook then
		return true
	end

	local result = player:addItemEx(logbook, false)
	if result ~= RETURNVALUE_NOERROR then
		logbook:remove()
		player:sendCancelMessage(Game.getReturnMessage(result))
		return true
	end

	player:setStorageValue(quest.CalassaQuest, 2)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a damaged logbook.")
	return true
end

calassaLogbook:uid(3114)
calassaLogbook:register()
