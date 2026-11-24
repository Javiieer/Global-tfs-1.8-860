local internalNpcName = "Captain Kurt"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 140,
	lookHead = 60,
	lookBody = 24,
	lookLegs = 38,
	lookFeet = 0,
	lookAddons = 0,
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

local destinations = {
	{ "Ab'Dendriel", Position(32734, 31668, 6) },
	{ "Carlin", Position(32387, 31820, 6) },
	{ "Thais", Position(32310, 32210, 6) },
	{ "Venore", Position(32954, 32022, 6) },
	{ "Liberty Bay", Position(32285, 32892, 6), true },
	{ "Edron", Position(33175, 31764, 6), true },
	{ "Darashia", Position(33289, 32481, 6), true },
}

npcHandler:setMessage(MESSAGE_GREET, "Ahoy, |PLAYERNAME|! Ready to sail? Ask me about your {passage}.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, function(npc, creature, _, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local currentTown = player:getTown()
	if not currentTown or currentTown:getName() ~= "Island of Destiny" then
		return false
	end

	message = message:lower():match("^%s*(.-)%s*$")
	local pending = destinations[npcHandler:getTopic(player)]
	if message == "no" and pending then
		npcHandler:setTopic(player, 0)
		return true
	end

	if message == "yes" and pending then
		if player:getVocation():getId() == VOCATION.ID.NONE then
			npcHandler:say("Choose a vocation before you leave the island.", npc, creature)
		elseif pending[3] and not player:isPremium() then
			npcHandler:say("You need a Premium account for that passage.", npc, creature)
		elseif player:getMoney() > 1000 then
			npcHandler:say("I can only take passengers carrying up to 1000 gold.", npc, creature)
		else
			local name, position = pending[1], pending[2]
			local town = Town(name)
			if town and player:teleportTo(position) then
				player:setTown(town)
				npcHandler:removeInteraction(npc, creature)
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are now a resident of " .. name .. ".")
			else
				npcHandler:say("That passage is unavailable. Please try again.", npc, creature)
			end
		end
		return true
	end

	for index, destination in ipairs(destinations) do
		if message == destination[1]:lower() then
			npcHandler:setTopic(player, index)
			npcHandler:say("Shall I take you to " .. destination[1] .. "?", npc, creature)
			return true
		end
	end
	if message == "passage" or message == "mainland" then
		npcHandler:setTopic(player, 0)
		local ports = "{Ab'Dendriel}, {Carlin}, {Thais} or {Venore}"
		if player:isPremium() then
			ports = ports .. ". I also sail to {Liberty Bay}, {Edron} and {Darashia}"
		end
		npcHandler:say("I can take you to " .. ports .. ".", npc, creature)
		return true
	end
	return false
end)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
