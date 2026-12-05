local internalNpcName = "Rapanaio"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 160,
	lookHead = 0,
	lookBody = 21,
	lookLegs = 20,
	lookFeet = 39,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

local isleOfEvilStorage = PlayerStorageKeys.isleOfEvilQuestline
local item = {
	MechanicalFishingRod = 9306,
	MechanicalFish = 9307,
	MachineCrate = 9390,
	NauticalMap = 9308,
	Vial = 2874,
}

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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local stage = player:getStorageValue(isleOfEvilStorage)
	if MsgContains(message, "mission") or MsgContains(message, "isle of evil") then
		if stage < 1 then
			if player:getLevel() < 35 then
				npcHandler:say("You need to be at least level 35 before I can take you into this dangerous matter.", npc, creature)
				return true
			end
			npcHandler:say("Would you help me discover the secrets of the Isle of Evil?", npc, creature)
			npcHandler:setTopic(playerId, 71)
		elseif stage == 1 then
			local rod = player:addItem(item.MechanicalFishingRod, 1, false)
			if not rod then
				npcHandler:say("Make room for my mechanical fishing rod, then ask me about your mission again.", npc, creature)
				return true
			end
			player:setStorageValue(isleOfEvilStorage, 2)
			npcHandler:say("For our first mission, fish a mechanical fish from the Yalahar sewers with this rod. Use nails for bait, then bring me the fish.", npc, creature)
		elseif stage == 2 then
			npcHandler:say("Did you catch a mechanical fish?", npc, creature)
			npcHandler:setTopic(playerId, 72)
		elseif stage == 3 then
			npcHandler:say("My inventions need a potent fuel. Bring me ten vials of rum.", npc, creature)
			npcHandler:setTopic(playerId, 73)
		elseif stage == 4 then
			npcHandler:say("Now I need one vial of fruit juice to keep the invention going.", npc, creature)
			npcHandler:setTopic(playerId, 74)
		elseif stage == 5 then
			npcHandler:say("Did Scutty give you the high-quality steam machine?", npc, creature)
			npcHandler:setTopic(playerId, 75)
		elseif stage == 6 then
			npcHandler:say("We cannot safely reach the Isle without a nautical map. Find the Explorer's Society map at its northern outpost and bring it to me.", npc, creature)
			npcHandler:setTopic(playerId, 76)
		elseif stage == 7 then
			npcHandler:say("The map is ready. Meet me aboard my ship when you are prepared for the dangerous voyage.", npc, creature)
		else
			npcHandler:say("We must continue our work on the Isle of Evil. Ask me again when you are ready for the next mission.", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 71 then
		if MsgContains(message, "yes") then
			player:setStorageValue(isleOfEvilStorage, 1)
			npcHandler:say("Excellent. Ask me about your mission and I will explain the first task.", npc, creature)
		else
			npcHandler:say("Come back if you change your mind.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 72 then
		if MsgContains(message, "yes") then
			if stage ~= 2 or not player:removeItem(item.MechanicalFish, 1) then
				npcHandler:say("I don't see a mechanical fish. Bring one back when you have caught it.", npc, creature)
				return true
			end
			player:setStorageValue(isleOfEvilStorage, 3)
			npcHandler:say("Excellent! My next mission needs ten vials of rum as fuel. Bring me exactly ten.", npc, creature)
		else
			npcHandler:say("Return when you have caught the mechanical fish.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 73 then
		if MsgContains(message, "yes") then
			if stage ~= 3 or not player:removeItem(item.Vial, 10, FLUID_RUM) then
				npcHandler:say("I need ten vials filled with rum. Please bring the correct amount.", npc, creature)
				return true
			end
			player:setStorageValue(isleOfEvilStorage, 4)
			npcHandler:say("Good. Now bring me one vial of fruit juice.", npc, creature)
		else
			npcHandler:say("Return when you have ten vials of rum.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 74 then
		if MsgContains(message, "yes") then
			if stage ~= 4 or not player:removeItem(item.Vial, 1, FLUID_FRUITJUICE) then
				npcHandler:say("I need one vial filled with fruit juice.", npc, creature)
				return true
			end
			player:setStorageValue(isleOfEvilStorage, 5)
			npcHandler:say("Excellent. The next mission requires a steam machine from Scutty.", npc, creature)
		else
			npcHandler:say("Return when you have the fruit juice.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 75 then
		if MsgContains(message, "yes") then
			if stage ~= 5 or not player:removeItem(item.MachineCrate, 1) then
				npcHandler:say("I need the machine crate Scutty was to lend us. Bring it when you have completed his experiment.", npc, creature)
				return true
			end
			player:setStorageValue(isleOfEvilStorage, 6)
			npcHandler:say("Excellent. Now we need a nautical map of the reefs around the isle. Ask me about your mission when you have found it.", npc, creature)
		else
			npcHandler:say("Speak to Scutty and complete his worm experiment first.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 76 then
		if MsgContains(message, "yes") then
			if stage ~= 6 or not player:removeItem(item.NauticalMap, 1) then
				npcHandler:say("I cannot depart without the Nautical Map. Bring it to me when you find it.", npc, creature)
				return true
			end
			player:setStorageValue(isleOfEvilStorage, 7)
			npcHandler:say("Good, the chart shows the safe passage. Meet me aboard my ship when you are ready to depart.", npc, creature)
		else
			npcHandler:say("Find the Nautical Map at the northern Explorer's Society outpost first.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Tell me about the {Isle of Evil} if you are ready to help." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "Me humble name is Rapanaio. Good old goblin name meaning honest, generous and nice person, I swear!" })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Psht! Not that loud! Evil lurks everywhere. Have you come to help me with a {mission}?")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
