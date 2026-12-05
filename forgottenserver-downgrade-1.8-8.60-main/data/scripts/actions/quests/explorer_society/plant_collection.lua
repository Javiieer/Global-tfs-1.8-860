-- The Explorer Society: collect the three Tiquandan samples in order.
local plantCollection = Action()

local samples = {
	[18] = { plant = 3874, item = 4868, nextStage = 19 }, -- Jungle bells
	[21] = { plant = 3885, item = 4870, nextStage = 22 }, -- Witches cauldron
	[24] = { plant = 3878, item = 4869, nextStage = 25 }, -- Giant jungle rose
}

function plantCollection.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local quest = Storage.Quest.U7_6.ExplorerSociety
	local stage = player:getStorageValue(quest.ThePlantCollection)
	local sample = samples[stage]
	if not sample or not target or target:getId() ~= sample.plant or player:getStorageValue(quest.QuestLine) ~= stage then
		return true
	end

	item:transform(sample.item)
	player:setStorageValue(quest.ThePlantCollection, sample.nextStage)
	player:setStorageValue(quest.QuestLine, sample.nextStage)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	return true
end

plantCollection:id(4867)
plantCollection:register()
