local crateSwap = Action()
function crateSwap.onUse(player, item, fromPosition, target)
	if not target or not target:isItem() or target:getId() ~= 116 then
		return false
	end

	if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 8 then
		player:sendCancelMessage("You are not ready to exchange this crate yet.")
		return true
	end

	item:transform(118)
	item:decay()
	target:getPosition():sendMagicEffect(CONST_ME_POFF)
	return true
end
crateSwap:id(117) -- Mateuz crate of wine flasks; Alkuriuis legacy item 7482.
crateSwap:register()
