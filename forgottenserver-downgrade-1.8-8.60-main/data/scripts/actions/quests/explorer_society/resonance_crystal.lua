-- The Explorer Society: record the ice music at unique item 3018.
local resonanceCrystal = Action()

function resonanceCrystal.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U7_6.ExplorerSociety
	if item:getId() ~= 7242 or player:getStorageValue(quest.TheIceMusic) ~= 60 or player:getStorageValue(quest.QuestLine) ~= 60 then
		return true
	end

	item:transform(7315)
	player:setStorageValue(quest.TheIceMusic, 61)
	player:setStorageValue(quest.QuestLine, 61)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

resonanceCrystal:uid(3018)
resonanceCrystal:register()
