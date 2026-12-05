-- The Explorer Society: preserve each required butterfly from its fresh corpse.
local butterflyHunt = Action()

local captures = {
	[9] = { corpse = 4992, item = 4865, nextStage = 10 }, -- Purple
	[12] = { corpse = 4993, item = 4866, nextStage = 13 }, -- Blue
	[15] = { corpse = 4991, item = 4864, nextStage = 16 }, -- Red
}

function butterflyHunt.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U7_6.ExplorerSociety
	local stage = player:getStorageValue(quest.TheButterflyHunt)
	local capture = captures[stage]
	if not capture or not target or target:getId() ~= capture.corpse or player:getStorageValue(quest.QuestLine) ~= stage then
		return true
	end

	item:transform(capture.item)
	target:remove()
	player:setStorageValue(quest.TheButterflyHunt, capture.nextStage)
	player:setStorageValue(quest.QuestLine, capture.nextStage)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

butterflyHunt:id(4863)
butterflyHunt:register()
