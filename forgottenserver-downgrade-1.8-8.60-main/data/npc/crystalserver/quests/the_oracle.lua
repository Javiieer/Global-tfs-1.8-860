local internalNpcName = "The Oracle"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookTypeEx = 2031,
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

local MIN_LEVEL = 8
local MAX_LEVEL = 9
local rookgaardOnly = getConfigInfo("rookgaardOnly") == true

local function getDepartureError(player)
	if rookgaardOnly then
		return "THE PASSAGE TO THE ISLAND OF DESTINY IS CLOSED DURING THE ROOKGAARD BETA."
	end

	local town = player:getTown()
	if not town or town:getName() ~= "Rookgaard" then
		return "ONLY RESIDENTS OF ROOKGAARD MAY LEAVE FROM HERE."
	end

	local level = player:getLevel()
	if level < MIN_LEVEL then
		return "CHILD! COME BACK WHEN YOU HAVE GROWN UP!"
	elseif level > MAX_LEVEL then
		return "YOU CAN ONLY LEAVE WITH LEVEL " .. MAX_LEVEL .. " OR LOWER."
	elseif player:getVocation():getId() ~= VOCATION.ID.NONE then
		return "YOU ALREADY HAVE A VOCATION!"
	end
end

local function greetCallback(npc, creature)
	local player = Player(creature)
	if not player then return false end
	local reason = getDepartureError(player)
	if reason then
		npcHandler:say(reason, npc, creature)
		return false
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	message = message:lower():match("^%s*(.-)%s*$")
	if message == "no" then
		npcHandler:setTopic(player, 0)
		return true
	end
	if message ~= "yes" then
		return false
	end

	if npcHandler:getTopic(player) == 0 then
		npcHandler:say("I WILL SEND YOU TO THE ISLAND OF DESTINY. YOU CANNOT RETURN TO ROOKGAARD. ARE YOU SURE?", npc, creature)
		npcHandler:setTopic(player, 1)
		return true
	end

	local reason = getDepartureError(player)
	if reason then
		npcHandler:setTopic(player, 0)
		npcHandler:say(reason, npc, creature)
		return true
	end

	local island = Town("Island of Destiny")
	if not island or not player:teleportTo(island:getTemplePosition()) then
		npcHandler:say("THE WAY TO THE ISLAND IS CLOSED. PLEASE TRY AGAIN.", npc, creature)
		return true
	end
	player:setTown(island)
	npcHandler:removeInteraction(npc, creature)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Welcome to the Island of Destiny. Head north to meet the four vocation trainers.")
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setMessage(MESSAGE_GREET, "|PLAYERNAME|, ARE YOU PREPARED TO FACE YOUR DESTINY?")
npcHandler:setMessage(MESSAGE_FAREWELL, "COME BACK WHEN YOU ARE PREPARED TO FACE YOUR DESTINY!")
npcHandler:setMessage(MESSAGE_WALKAWAY, "COME BACK WHEN YOU ARE PREPARED TO FACE YOUR DESTINY!")

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
