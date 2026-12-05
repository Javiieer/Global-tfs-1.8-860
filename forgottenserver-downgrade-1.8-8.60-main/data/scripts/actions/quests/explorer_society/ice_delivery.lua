-- The Explorer Society: collect a short-lived icicle in Folda.
local iceDelivery = Action()

function iceDelivery.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U7_6.ExplorerSociety
	if not target or target:getId() ~= 4994 or player:getStorageValue(quest.TheIceDelivery) ~= 6 or player:getStorageValue(quest.QuestLine) ~= 6 then
		return true
	end

	if not player:addItem(4837, 1) then
		player:sendCancelMessage("You need enough room to take the icicle.")
		return true
	end

	player:setStorageValue(quest.TheIceDelivery, 7)
	player:setStorageValue(quest.QuestLine, 7)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

iceDelivery:id(4872)
iceDelivery:register()
