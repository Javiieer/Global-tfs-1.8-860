-- Secret Service (8.1): AVIN Mission 02, File AH-X17L89.
-- The active ClientID QA map places the target drawers at UID 12575,
-- Position(32311, 32177, 5).
local fileDrawer = Action()

function fileDrawer.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local missionStorage = Storage.Quest.U8_1.SecretService.AVINMission02
	if player:getStorageValue(missionStorage) ~= 1 then
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You find nothing of interest.")
		return true
	end

	local fileId = 403 -- File AH-X17L89 in the Mateuz item catalog.
	if player:getItemCount(fileId) > 0 then
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You already have File AH-X17L89.")
		return true
	end

	if player:addItem(fileId, 1, false) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found File AH-X17L89.")
	else
		player:sendTextMessage(MESSAGE_STATUS_SMALL, "You need enough room to take the file.")
	end
	return true
end

fileDrawer:uid(12575)
fileDrawer:register()
