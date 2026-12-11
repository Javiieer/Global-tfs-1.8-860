-- An Uneasy Alliance, Mission 2: destroy the lizard scrying device.
-- The active ClientID map places this item as ID 10186 without an AID/UID.
local scryingBall = Action()

function scryingBall.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U8_54.AnUneasyAlliance
	if player:getStorageValue(quest.Questline) ~= 3 then
		return true
	end

	player:setStorageValue(quest.Questline, 4)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You destroyed the lizard scrying device. Report to Curos.")
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	return true
end

scryingBall:id(10186)
scryingBall:register()
