local internalNpcName = "Rapanaioboat"
local npcDisplayName = "Rapanaio"
local npcType = Game.createNpcType(internalNpcName)
-- Keep the map binding key distinct while preserving the classic visible name.
npcType:name(npcDisplayName)
local npcConfig = {}

npcConfig.name = npcDisplayName
npcConfig.description = npcDisplayName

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

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Our underwater boat is ready for the voyage." },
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

-- The Isle of Evil (8.50): eight consecutive confirmations before departure.
local questStorage = PlayerStorageKeys.isleOfEvilQuestline
local destination = Position(32668, 31457, 6)
local confirmationResponses = {
	[81] = "You are aware that this could mean your death? The evil is probably overpowering, and I will have to stay with the boat if you die. Do you still think this is a good idea?",
	[82] = "Now seriously, you do not have to do this. I would not blame you. Do you really want to take the risk?",
	[83] = "Are you absolutely sure?",
	[84] = "Honestly?",
	[85] = "This is your last chance. Do you really want to do this?",
	[86] = "Well, I guess it is time for us to depart, right?",
	[87] = "I hope I will not regret this. We had better talk about your future mission when we arrive. Shall we really depart?",
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local stage = player:getStorageValue(questStorage)
	local topic = npcHandler:getTopic(playerId)
	if MsgContains(message, "mission") or MsgContains(message, "evil isle") then
		if stage == 7 then
			npcHandler:say("Hello, my friend. This underwater boat will let us reach the Isle of Evil unseen. Are you prepared for the dangerous trip?", npc, creature)
			npcHandler:setTopic(playerId, 81)
		elseif stage >= 8 then
			npcHandler:say("We have arrived. Speak to me about your mission once we are ready to leave this place.", npc, creature)
		else
			npcHandler:say("Bring me the nautical map first. We cannot depart without it.", npc, creature)
		end
	elseif topic >= 81 and topic <= 88 then
		if not MsgContains(message, "yes") then
			npcHandler:say("Take your time. Return when you are ready for the voyage.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		if stage ~= 7 then
			npcHandler:say("We cannot depart until the nautical map mission is complete.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		if topic < 88 then
			npcHandler:say(confirmationResponses[topic], npc, creature)
			npcHandler:setTopic(playerId, topic + 1)
			return true
		end

		local departurePosition = player:getPosition()
		if not player:teleportTo(destination) then
			player:sendCancelMessage("The boat cannot reach the island from here. Please try again later.")
			return true
		end
		player:setStorageValue(questStorage, 8)
		departurePosition:sendMagicEffect(CONST_ME_POFF)
		destination:sendMagicEffect(CONST_ME_TELEPORT)
		npcHandler:say("So be it! We have arrived. Talk to me about your mission when you are ready.", npc, creature)
		npcHandler:setTopic(playerId, 0)
		return true
	end
	return false
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "My name is Rapanaio from the Royal Tibia Line." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I am the captain of this sailing-ship." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Welcome on board, |PLAYERNAME|. Ask me about your {mission} when you are ready for the Isle of Evil.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye. Recommend us if you were satisfied with our service.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye then.")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
