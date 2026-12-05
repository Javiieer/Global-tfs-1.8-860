local throneActionId = 4202

local whoopeeCushion = Action()
function whoopeeCushion.onUse(player, item, fromPosition, target)
	if not target or not target:isItem() or target:getActionId() ~= throneActionId then
		return false
	end

	local storage = Storage.Quest.U8_1.WhatAFoolishQuest
	if player:getStorageValue(storage.Questline) ~= 17
		or player:getStorageValue(storage.WhoopeeCushion) == 1 then
		player:sendCancelMessage("You cannot use the whoopee cushion here now.")
		return true
	end

	if not item:remove(1) then
		return true
	end

	player:setStorageValue(storage.WhoopeeCushion, 1)
	player:say("Prrrrt!", TALKTYPE_MONSTER_SAY)
	player:getPosition():sendMagicEffect(CONST_ME_POFF)
	target:getPosition():sendMagicEffect(CONST_ME_POFF)
	return true
end
whoopeeCushion:id(121) -- Mateuz Whoopee Cushion; Alkuriuis legacy item 7485.
whoopeeCushion:register()
