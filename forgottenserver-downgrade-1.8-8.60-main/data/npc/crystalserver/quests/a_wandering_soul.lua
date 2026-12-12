local internalNpcName = "A Wandering Soul"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName
npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 1500
npcConfig.walkRadius = 2
npcConfig.outfit = {
	lookType = 130,
	lookBody = 11,
	lookLegs = 10,
	lookFeet = 28,
}
npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
local BloodBrothers = Storage.Quest.U8_4.BloodBrothers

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

local function greetCallback(npc, creature)
	local player = Player(creature)
	if player:getStorageValue(BloodBrothers.Mission05) >= 0 then
		npcHandler:setMessage(MESSAGE_GREET, "You... again... leave me finally alone in my mourning...")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Is that you...? No... it's not... she never woke up again... the pain... cursed... to wander... Leave me alone in my mourning...")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if not MsgContains(message, "blood crystal") then
		return true
	end

	local mission = player:getStorageValue(BloodBrothers.Mission05)
	if mission ~= 2 and mission ~= 3 then
		npcHandler:say("What the...? I don't know anything about that...", npc, creature)
		return true
	end

	local chargedCrystal = player:getItemById(8225, true)
	if chargedCrystal then
		npcHandler:say("Your crystal is already charged. The energy will fade with time.", npc, creature)
		return true
	end

	local crystal = player:getItemById(8453, true)
	if not crystal then
		npcHandler:say("What the...? I don't know anything about that...", npc, creature)
		return true
	end

	crystal:transform(8225)
	crystal:decay()
	npcHandler:say("What the...? I don't know anything about that... still... the pain felt a little less intense for a second... relieving... but will never be gone.", npc, creature)
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
