local internalNpcName = "Sinatuki"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 260,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

keywordHandler:addKeyword({ "Chuqua" }, StdModule.say, { npcHandler = npcHandler, text = "Chuqua jamjam!! Tiyopa Sinatuki?" })

local fishItemIds = { 7158, 7159 }
local fishCountStorage = Storage.Quest.U8_0.SinatukiQuest.FishCount
local rewardStorage = Storage.Quest.U8_0.SinatukiQuest.Reward

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)

	if not MsgContains(message, "Nupi") then
		return true
	end

	if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) < 3 or player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) < 5 then
		return true
	end

	if player:getStorageValue(rewardStorage) == 1 then
		npcHandler:say("Kisavuta! <giggles>", npc, creature)
		return true
	end

	local currentCount = math.max(0, player:getStorageValue(fishCountStorage))
	local available = player:getItemCount(fishItemIds[1]) + player:getItemCount(fishItemIds[2])
	if available == 0 then
		npcHandler:say("Kisavuta! <giggles>", npc, creature)
		return true
	end

	local acceptedCount = math.min(available, 100 - currentCount)
	if currentCount + acceptedCount == 100 then
		-- Add the reward first so a full inventory never consumes the last fish.
		if not player:addItem(7290, 5) then
			npcHandler:say("Please make room for my gift first.", npc, creature)
			return true
		end
	end

	local remainingToRemove = acceptedCount
	for _, itemId in ipairs(fishItemIds) do
		local count = math.min(remainingToRemove, player:getItemCount(itemId))
		if count > 0 then
			player:removeItem(itemId, count)
			remainingToRemove = remainingToRemove - count
		end
		if remainingToRemove == 0 then
			break
		end
	end

	local newCount = currentCount + acceptedCount
	player:setStorageValue(fishCountStorage, newCount)
	if newCount == 100 then
		player:setStorageValue(rewardStorage, 1)
		npcHandler:say("Jinuma, suvituka siq chuqua!! Nguraka, nguraka! <happily takes the food from you and gives you five shards>", npc, creature)
	else
		npcHandler:say("Jinuma, suvituka siq chuqua!! Nguraka, nguraka! <happily takes the food from you>", npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
