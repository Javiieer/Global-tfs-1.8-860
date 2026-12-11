-- What a Foolish Quest, Mission 09: sign Sam's contract with the vanishing ink.
local signWhatAFoolishContract = Action()

function signWhatAFoolishContract.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local contractStorage = Storage.Quest.U8_1.WhatAFoolishQuest.Contract
	if item.itemid ~= 127 or target.itemid ~= 129 then
		return false
	end

	if player:getStorageValue(contractStorage) ~= 1 then
		return false
	end

	player:say("You sign the contract", TALKTYPE_MONSTER_SAY)
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
	player:setStorageValue(contractStorage, 0)
	item:remove()
	target:transform(128)
	return true
end

signWhatAFoolishContract:id(127)
signWhatAFoolishContract:register()
