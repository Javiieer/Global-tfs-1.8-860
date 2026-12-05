local internalNpcName = "Cranky Lizard Crone"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 339,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

-- Messages
local newAddon = "Here you are, enjoy your brand new addon!"
local noItems = "You do not have all the required items."
local already = "It seems you already have this addon, don't you try to mock me son!"
local spiritQuest = Storage.Quest.U8_6.TheSpiritWillGetYou

local function spiritMission(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	if not player then
		return true
	end
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U8_6.WrathOfTheEmperor.Questline) < 1 then
		npcHandler:say("You need to have joined the resistance in Zao before I can ask you for help.", npc, creature)
		return true
	end

	local progress = player:getStorageValue(spiritQuest.Questline)
	if progress < 1 then
		npcHandler:say({
			"Yez, yez, I could need your azziztanze indeed. I am all alone, all on my own. But zey will not leave me in peaze. Zeir zpiritz, zey haunt me.",
			"I need you to find three Faded Last Wills in the gorgeouz houzez around here and bring them back to me. Will you help?",
		}, npc, creature)
		npcHandler:setTopic(playerId, 3)
	elseif progress == 1 then
		npcHandler:say("Have you found the three Faded Last Wills I asked you to bring me?", npc, creature)
		npcHandler:setTopic(playerId, 4)
	else
		npcHandler:say("Thank you again. You have already helped me lay their spirits to rest.", npc, creature)
	end
	return true
end

local function acceptSpiritMission(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	if not player then
		return true
	end

	local playerId = player:getId()
	if npcHandler:getTopic(playerId) == 3 then
		player:setStorageValue(spiritQuest.Questline, 1)
		player:setStorageValue(spiritQuest.Mission, 1)
		npcHandler:say("Good. Find the three Faded Last Wills and return to me when you have them.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 4 then
		if player:getItemCount(11544) < 3 then
			npcHandler:say("You have not brought me all three Faded Last Wills yet.", npc, creature)
			return true
		end

		if not player:removeItem(11544, 3) then
			npcHandler:say("I cannot take the wills from you right now. Please try again.", npc, creature)
			return true
		end

		player:setStorageValue(spiritQuest.Questline, 2)
		player:setStorageValue(spiritQuest.Mission, 2)
		player:addExperience(player:getLevel() * 50, true)
		npcHandler:say("Thank you. Their last wishes can finally be fulfilled. Take this experience as a token of my gratitude.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

local function declineSpiritMission(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	if player then
		npcHandler:say("Then leave me to my sorrow.", npc, creature)
		npcHandler:setTopic(player:getId(), 0)
	end
	return true
end

local missionNode = keywordHandler:addKeyword({ "mission" }, spiritMission, {})
missionNode:addChildKeyword({ "yes" }, acceptSpiritMission, {})
missionNode:addChildKeyword({ "no" }, declineSpiritMission, {})

--WAYFARER START --
function WayfarerFirst(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	if not player then
		return
	end

	if player:isPremium() then
		if player:getStorageValue(Storage.WayfarerOutfit) < 1 then
			if player:getItemCount(11701) > 0 then
				if player:removeItem(11701, 1) then
					npcHandler:say(newAddon, npc, creature)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					player:addOutfitAddon(366, 1)
					player:addOutfitAddon(367, 1)
					player:setStorageValue(Storage.WayfarerOutfit, 1)
				end
			else
				npcHandler:say(noItems, npc, creature)
			end
		else
			npcHandler:say(already, npc, creature)
		end
	end
end

function WayfarerSecond(npc, creature, message, keywords, parameters, node)
	local player = Player(creature)
	if not player then
		return
	end

	if player:isPremium() then
		if player:getStorageValue(Storage.WayfarerOutfit + 1) < 1 then
			if player:getItemCount(11700) > 0 then
				if player:removeItem(11700, 1) then
					npcHandler:say(newAddon, npc, creature)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					player:addOutfitAddon(366, 2)
					player:addOutfitAddon(367, 2)
					player:setStorageValue(Storage.WayfarerOutfit + 1, 1)
				end
			else
				npcHandler:say(noItems, npc, creature)
			end
		else
			npcHandler:say(already, npc, creature)
		end
	end
end

-- WAYFARER END --
keywordHandler:addKeyword({ "addons" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "I can offer you first & second addons of the following outfit: {Wayfarer}." })

keywordHandler:addKeyword({ "storage" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask about {first addon} or {second addon}." })

keywordHandler:addKeyword({ "outfit" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Ask about {first addon} or {second addon}." })

keywordHandler:addKeyword({ "help" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "llected all the required pieces, say 'yes' and voila - you got yourself an addon!" })

local node1 = keywordHandler:addKeyword({ "first addon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To achieve the first storage addon you need to give me the Old Cape. Do you have them with you?" })
node1:addChildKeyword({ "yes" }, WayfarerFirst, {})
node1:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Alright then. Come back when you got all neccessary items.", reset = true })

local node2 = keywordHandler:addKeyword({ "second addon" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "To achieve the second storage addon you need to give me the Sedge Hat. Do you have them with you?" })
node2:addChildKeyword({ "yes" }, WayfarerSecond, {})
node2:addChildKeyword({ "no" }, StdModule.say, { npcHandler = npcHandler, onlyFocus = true, text = "Alright then. Come back when you got all neccessary items.", reset = true })
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
