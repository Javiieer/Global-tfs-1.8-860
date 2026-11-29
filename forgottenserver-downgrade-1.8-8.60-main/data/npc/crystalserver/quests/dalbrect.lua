local internalNpcName = "Dalbrect"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 129,
	lookHead = 76,
	lookBody = 97,
	lookLegs = 67,
	lookFeet = 76,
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

local broochId = 3205
local sailing = {
	npcHandler = npcHandler,
	premium = false,
	msg = "Have a nice trip!",
	cost = 10,
	destination = Position(32190, 31957, 6),
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	message = message:lower():match("^%s*(.-)%s*$")
	local progress = player:questKV("white-raven-monastery")
	local topic = npcHandler:getTopic(player)
	if message == "brooch" then
		if progress:get("passage") then
			npcHandler:setTopic(player, 0)
			npcHandler:say("You have recovered my brooch. I am in your debt, my friend!", npc, creature)
		else
			npcHandler:setTopic(player, 1)
			npcHandler:say("Would you like me to examine a brooch?", npc, creature)
		end
	elseif message == "passage" then
		if progress:get("passage") then
			npcHandler:setTopic(player, 3)
			npcHandler:say("I can sail you to the Isle of the Kings for 10 gold. Is that okay?", npc, creature)
		else
			npcHandler:setTopic(player, 0)
			npcHandler:say("I dare not take strangers to the Isle of the Kings.", npc, creature)
		end
	elseif message == "no" and topic > 0 then
		npcHandler:setTopic(player, 0)
		npcHandler:say("Let me know if you change your mind.", npc, creature)
	elseif message == "yes" and topic == 1 then
		if player:getItemCount(broochId) > 0 then
			npcHandler:setTopic(player, 2)
			npcHandler:say("I recognize my family's arms! Will you give me the brooch?", npc, creature)
		else
			npcHandler:setTopic(player, 0)
			npcHandler:say("I don't see my family's brooch.", npc, creature)
		end
	elseif message == "yes" and topic == 2 then
		npcHandler:setTopic(player, 0)
		if player:removeItem(broochId, 1) then
			progress:set("passage", true)
			npcHandler:say("Thank you! I shall consider you my friend. Ask for a passage whenever you need it.", npc, creature)
		else
			npcHandler:say("Please bring the brooch with you before we speak again.", npc, creature)
		end
	elseif message == "yes" and topic == 3 and progress:get("passage") then
		npcHandler:setTopic(player, 0)
		return StdModule.travel(player:getId(), message, nil, sailing)
	else
		return false
	end
	return true
end

keywordHandler:addKeyword({ "name" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "My name is Dalbrect Windtrouser, of the once proud Windtrouser family.",
})
keywordHandler:addKeyword({ "hut" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I am merely a humble fisher now that nothing is left of my noble {legacy}.",
})
keywordHandler:addKeyword({ "legacy" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Once my family was once noble and wealthy, but {fate} turned against us and threw us into poverty.",
})
keywordHandler:addKeyword({ "poverty" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "When Carlin tried to colonize the region now known as the ghostlands, \z
				my ancestors put their fortune in that {project}.",
})
keywordHandler:addKeyword({ "fate" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "When Carlin tried to colonize the region now known as the ghostlands, \z
				my ancestors put their fortune in that {project}.",
})
keywordHandler:addKeyword({ "ghostlands" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Our family fortune was lost when the colonization of those cursed lands failed. \z
				Now nothing is left of our fame or our fortune. \z
				If I only had something as a reminder of those better times. <sigh>",
})
keywordHandler:addKeyword({ "project" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Our family fortune was lost when the colonization of those cursed lands failed. \z
				Now nothing is left of our fame or our fortune. \z
				If I only had something as a reminder of those better times. <sigh>",
})
keywordHandler:addKeyword({ "carlin" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "To think my family used to belong to the local nobility! And now those arrogant women are in charge!",
})
keywordHandler:addKeyword({ "need" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "There is little I can offer you but a trip with my boat. \z
				Are you looking for a {passage} to the isle of kings perhaps?",
})
keywordHandler:addKeyword({ "ship" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "My ship is my only pride and joy.",
})

npcHandler:setMessage(MESSAGE_GREET, "Be greeted, traveller |PLAYERNAME|. Welcome to my {hut}.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye. You are welcome.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
