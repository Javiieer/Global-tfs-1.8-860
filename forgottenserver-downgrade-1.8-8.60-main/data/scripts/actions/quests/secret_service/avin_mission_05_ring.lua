-- Secret Service (8.1): AVIN Mission 05, Family Signet Ring.
-- The active ClientID QA map places the quest box at UID 39109,
-- Position(32180, 31930, 11).
local ringBox = Action()

function ringBox.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local missionStorage = Storage.Quest.U8_1.SecretService.AVINMission05
	if player:getStorageValue(missionStorage) ~= 1 then
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You find nothing of interest.")
		return true
	end

	local ringId = 406 -- Family Signet Ring in the Mateuz item catalog.
	if player:getItemCount(ringId) > 0 then
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You already have the Family Signet Ring.")
		return true
	end

	if player:addItem(ringId, 1, false) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a family signet ring.")
	else
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You need enough room to take the ring.")
	end
	return true
end

ringBox:uid(39109)
ringBox:register()
