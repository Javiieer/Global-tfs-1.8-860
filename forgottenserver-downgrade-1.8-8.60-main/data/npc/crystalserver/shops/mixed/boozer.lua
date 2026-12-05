local internalNpcName = "Boozer"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 128,
	lookHead = 76,
	lookBody = 20,
	lookLegs = 116,
	lookFeet = 76,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
local questStorage = PlayerStorageKeys.ultimateBoozeQuest
local defaultTibiaTalesStorage = Storage.Quest.U8_1.TibiaTales.DefaultStart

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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		local progress = player:getStorageValue(questStorage)
		if progress == 2 then
			if player:getItemCount(136) < 1 then
				npcHandler:say("I still need the special dwarvish brown ale. Bring me the filled beer bottle from Kazordoon.", npc, creature)
				return true
			end

			local shovel = player:addItem(5710, 1, false)
			if not shovel then
				npcHandler:say("Make room for the light shovel and the platinum coins, then ask me about the mission again.", npc, creature)
				return true
			end

			local coins = player:addItem(3035, 10, false)
			if not coins then
				shovel:remove()
				npcHandler:say("Make room for the light shovel and the platinum coins, then ask me about the mission again.", npc, creature)
				return true
			end

			if not player:removeItem(136, 1) then
				coins:remove()
				shovel:remove()
				npcHandler:say("I still need the special dwarvish brown ale. Bring me the filled beer bottle from Kazordoon.", npc, creature)
				return true
			end

			player:setStorageValue(questStorage, 3)
			npcHandler:setTopic(playerId, 0)
			player:addExperience(100, true)
			npcHandler:say("Yessss! Now I only need to build my own small brewery, figure out the secret recipe, duplicate the dwarvish brew and BANG I'll be back in business! Here take this as a reward.", npc, creature)
		elseif progress < 1 then
			npcHandler:setTopic(playerId, 1)
			npcHandler:say("Shush!! I don't want everybody to know what I am up to. Listen, things are not going too well, I need a new attraction. Do you want to help me?", npc, creature)
		elseif progress == 1 then
			npcHandler:setTopic(playerId, 0)
			npcHandler:say("Take the empty beer bottle to the brewery in Kazordoon, fill it with their special brown ale, and bring it back to me.", npc, creature)
		else
			npcHandler:setTopic(playerId, 0)
			npcHandler:say("Thanks again for the dwarvish brown ale. I am busy with my new brewery now.", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 and player:getStorageValue(questStorage) < 1 then
			if not player:addItem(138, 1, false) then
				npcHandler:setTopic(playerId, 0)
				npcHandler:say("Make room for the empty beer bottle, then ask me about the mission again.", npc, creature)
				return true
			end

			player:setStorageValue(defaultTibiaTalesStorage, 1)
			player:setStorageValue(questStorage, 1)
			npcHandler:setTopic(playerId, 0)
			npcHandler:say("Good! Listen closely. Take this bottle and go to Kazordoon. I need a sample of their very special brown ale. You may find a cask in their brewery. Come back as soon as you got it.", npc, creature)
		end
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Welcome to the Hard Rock Racing Track, |PLAYERNAME|.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcConfig.shop = {
	{ itemName = "bread", clientId = 3600, buy = 4 },
	{ itemName = "cask of brown ale", clientId = 8774, buy = 3000 },
	{ itemName = "cheese", clientId = 3607, buy = 6 },
	{ itemName = "cookie", clientId = 3598, buy = 5 },
	{ itemName = "ham", clientId = 3582, buy = 8 },
	{ itemName = "ice cream cone", clientId = 229, buy = 10 },
	{ itemName = "meat", clientId = 3577, buy = 5 },
	{ itemName = "mug of beer", clientId = 2880, buy = 2, count = 3 },
	{ itemName = "mug of lemonade", clientId = 2880, buy = 2, count = 12 },
	{ itemName = "mug of water", clientId = 2880, buy = 2, count = 1 },
	{ itemName = "mug of wine", clientId = 2880, buy = 3, count = 2 },
}
-- On buy npc shop message
npcType.onBuyItem = function(npc, player, itemId, subType, amount, ignore, inBackpacks, totalCost)
	npc:sellItem(player, itemId, amount, subType, 0, ignore, inBackpacks)
end
-- On sell npc shop message
npcType.onSellItem = function(npc, player, itemId, subtype, amount, ignore, name, totalCost)
	player:sendTextMessage(MESSAGE_INFO_DESCR, string.format("Sold %ix %s for %i gold.", amount, name, totalCost))
end
-- On check npc shop message (look item)
npcType.onCheckItem = function(npc, player, clientId, subType) end

npcType:register(npcConfig)
