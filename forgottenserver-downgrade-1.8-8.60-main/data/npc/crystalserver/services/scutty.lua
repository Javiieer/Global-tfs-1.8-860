local internalNpcName = "Scutty"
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
	lookHead = 76,
	lookBody = 0,
	lookLegs = 19,
	lookFeet = 114,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

local isleOfEvilStorage = PlayerStorageKeys.isleOfEvilQuestline
local isleOfEvilWormStorage = PlayerStorageKeys.isleOfEvilWorms
local isleOfEvilWormCount = PlayerStorageKeys.isleOfEvilWormCount
local isleOfEvilWormPenalty = PlayerStorageKeys.isleOfEvilWormPenalty
local item = {
	WormPunisher = 9234,
	MachineCrate = 9390,
}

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

	local questStage = player:getStorageValue(isleOfEvilStorage)
	local wormStage = player:getStorageValue(isleOfEvilWormStorage)
	if MsgContains(message, "machine") or MsgContains(message, "mission") then
		if questStage < 5 then
			npcHandler:say("I can only discuss that machine with someone sent by Rapanaio.", npc, creature)
		elseif wormStage < 1 then
			npcHandler:say("Rapanaio wants my steam machine? First, help me with an experiment. Some Carrion Worms have entered my drilling-worm kennel. Will you scare them away?", npc, creature)
			npcHandler:setTopic(playerId, 81)
		elseif wormStage == 1 then
			if player:getStorageValue(isleOfEvilWormPenalty) == 1 then
				npcHandler:say("You hit one of my drilling worms! The fee for the damage is 500 gold. Do you want to pay and start over?", npc, creature)
				npcHandler:setTopic(playerId, 82)
			else
				npcHandler:say("Heat the Worm Punisher at the red crucible, then use it on six Carrion Worms before it cools. Do not hit the tame drilling worms. Report back when six Carrion Worms have fled.", npc, creature)
			end
		elseif wormStage == 2 then
			local crate = player:addItem(item.MachineCrate, 1, false)
			if not crate then
				npcHandler:say("Make room for the machine crate, then report your mission again.", npc, creature)
				return true
			end
			player:setStorageValue(isleOfEvilWormStorage, 3)
			npcHandler:say("You did it. Here is the high-quality steam machine. Take it to Rapanaio.", npc, creature)
		else
			npcHandler:say("I have already given you the machine. Take the crate to Rapanaio.", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 82 then
		if MsgContains(message, "yes") then
			if player:getStorageValue(isleOfEvilStorage) ~= 5 or player:getStorageValue(isleOfEvilWormStorage) ~= 1 or player:getStorageValue(isleOfEvilWormPenalty) ~= 1 then
				npcHandler:say("There is no restart fee to pay right now.", npc, creature)
			else
				local restoredPunisher = false
				if player:getItemCount(item.WormPunisher) == 0 and player:getItemCount(9201) == 0 then
					if not player:addItem(item.WormPunisher, 1, false) then
						npcHandler:say("Make room for the Worm Punisher, then ask me to let you continue.", npc, creature)
						return true
					end
					restoredPunisher = true
				end
				if player:removeMoney(500) then
					player:setStorageValue(isleOfEvilWormCount, 0)
					player:setStorageValue(isleOfEvilWormPenalty, 0)
					npcHandler:say("The fee is paid. Start your worm hunt again, and do not hit the drilling worms this time.", npc, creature)
				else
					if restoredPunisher then
						player:removeItem(item.WormPunisher, 1)
					end
					npcHandler:say("You need 500 gold to pay for the damage before you can start over.", npc, creature)
				end
			end
		else
			npcHandler:say("Come back when you are ready to pay the fee and restart the task.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 81 then
		if MsgContains(message, "yes") then
			if player:getStorageValue(isleOfEvilQuestline) ~= 5 then
				npcHandler:say("Ask Rapanaio about your mission first.", npc, creature)
			elseif player:getItemCount(item.WormPunisher) > 0 then
				player:setStorageValue(isleOfEvilWormCount, 0)
				player:setStorageValue(isleOfEvilWormPenalty, 0)
				player:setStorageValue(isleOfEvilWormStorage, 1)
				npcHandler:say("Good. You already have a Worm Punisher. Heat it at the crucible and drive away six Carrion Worms; leave the tame worms alone.", npc, creature)
			else
				local punisher = player:addItem(item.WormPunisher, 1, false)
				if not punisher then
					npcHandler:say("Make room for the Worm Punisher, then ask me about the machine again.", npc, creature)
					return true
				end
				player:setStorageValue(isleOfEvilWormStorage, 1)
				player:setStorageValue(isleOfEvilWormCount, 0)
				player:setStorageValue(isleOfEvilWormPenalty, 0)
				npcHandler:say("Good. Heat the Worm Punisher at the crucible and drive away six Carrion Worms; leave the tame worms alone.", npc, creature)
			end
		else
			npcHandler:say("Come back when you are ready to help.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addKeyword({ "machine" }, StdModule.say, { npcHandler = npcHandler, text = "Rapanaio wants to borrow my high-quality {machine}, but I need help with an experiment first." })
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Ask me about the {machine} Rapanaio needs." })
keywordHandler:addKeyword({ "worms" }, StdModule.say, { npcHandler = npcHandler, text = "Use the heated Worm Punisher on six Carrion Worms. Do not hit the tame drilling worms." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:setMessage(MESSAGE_GREET, "Hi there. Do you want to know about the {machine}?")
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
