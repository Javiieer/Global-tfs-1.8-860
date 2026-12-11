local internalNpcName = "Grodrik"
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
	lookHead = 96,
	lookBody = 120,
	lookLegs = 60,
	lookFeet = 116,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

local questStorage = PlayerStorageKeys.scatterbrainedSorcerer
local grodrikStorage = PlayerStorageKeys.scatterbrainedSorcererGrodrik
local beerMugItemId = 2880
local favouriteAxeItemId = 9142 -- Mateuz item catalog: Grodrik's favourite axe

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
	if player:getStorageValue(questStorage) ~= 10 then
		return true
	end

	local stage = player:getStorageValue(grodrikStorage)
	if stage < 0 then
		stage = 0
		player:setStorageValue(grodrikStorage, stage)
	end

	local function takeBeer(nextStage, reply)
		if not player:removeItem(beerMugItemId, 1, FLUID_BEER) then
			npcHandler:say("My mug is empty. Bring me a mug of beer first.", npc, creature)
			return
		end
		player:setStorageValue(grodrikStorage, nextStage)
		npcHandler:say(reply, npc, creature)
	end

	if stage == 0 and MsgContains(message, "problems") then
		player:setStorageValue(grodrikStorage, 1)
		npcHandler:say("My problem is that my beer is gone. Do you have a mug for me?", npc, creature)
	elseif stage == 1 and MsgContains(message, "yes") then
		takeBeer(2, "Thanks. I miss having a woman to share my evenings with.")
	elseif stage == 2 and MsgContains(message, "woman") then
		player:setStorageValue(grodrikStorage, 3)
		npcHandler:say("I am shy around women, especially strangers. Still, you have been kind with the beer.", npc, creature)
	elseif stage == 3 and MsgContains(message, "beer") then
		takeBeer(4, "Thanks, stranger. What did you want to talk about?")
	elseif stage == 4 and MsgContains(message, "woman") then
		player:setStorageValue(grodrikStorage, 5)
		npcHandler:say("I have never had a girlfriend. I sometimes feel rather lonely.", npc, creature)
	elseif stage == 5 and MsgContains(message, "beer") then
		takeBeer(6, "Thanks, stranger. Go on.")
	elseif stage == 6 and MsgContains(message, "woman") then
		player:setStorageValue(grodrikStorage, 7)
		npcHandler:say("A partner would need to understand my habits, especially my love of beer.", npc, creature)
	elseif stage == 7 and MsgContains(message, "beer") then
		takeBeer(8, "Thanks. What else did you want to say?")
	elseif stage == 8 and MsgContains(message, "wishes") then
		player:setStorageValue(grodrikStorage, 9)
		npcHandler:say("Those are personal wishes. I would like a tall, strong woman with a blonde beard who is adventurous and can brew beer.", npc, creature)
	elseif stage == 9 and MsgContains(message, "lonely") then
		player:setStorageValue(grodrikStorage, 10)
		npcHandler:say("You do not know what it is like to be alone. I only have my beer, and this mug is almost empty.", npc, creature)
	elseif stage == 10 and MsgContains(message, "beer") then
		takeBeer(11, "Thanks. Someone should respect my wishes and tolerate my habits.")
	elseif stage == 11 and MsgContains(message, "lonely") then
		player:setStorageValue(grodrikStorage, 12)
		npcHandler:say("It is hard to find someone who respects your wishes and your habits.", npc, creature)
	elseif stage == 12 and MsgContains(message, "wishes") then
		player:setStorageValue(grodrikStorage, 13)
		npcHandler:say("My wishes are humble: a tall, strong woman with a blonde beard, adventurous and able to brew beer.", npc, creature)
	elseif stage == 13 and MsgContains(message, "beer") then
		takeBeer(14, "Thanks, stranger. What else?")
	elseif stage == 14 and MsgContains(message, "wishes") then
		player:setStorageValue(grodrikStorage, 15)
		npcHandler:say("That is what I hope for in a partner, though I doubt I will find someone like that.", npc, creature)
	elseif stage == 15 and MsgContains(message, "woman") then
		player:setStorageValue(grodrikStorage, 16)
		npcHandler:say("I have never had a girlfriend. I feel lonely sometimes, but it is not really your business.", npc, creature)
	elseif stage == 16 and MsgContains(message, "beer") then
		takeBeer(17, "Thanks. Did you want to say something else?")
	elseif stage == 17 and MsgContains(message, "dating") then
		player:setStorageValue(grodrikStorage, 18)
		npcHandler:say("A dating service might not be such a bad idea. Do you need a personal item from me for registration?", npc, creature)
	elseif stage == 18 and MsgContains(message, "yes") then
		if player:getItemCount(favouriteAxeItemId) > 0 then
			player:setStorageValue(grodrikStorage, 19)
			npcHandler:say("You already have my favourite axe. Please take it to Eclesius.", npc, creature)
			return true
		end
		local axe = Game.createItem(favouriteAxeItemId, 1)
		if not axe or player:addItemEx(axe, false) ~= RETURNVALUE_NOERROR then
			if axe then axe:remove() end
			npcHandler:say("I cannot hand you the axe safely right now. Make room and ask me again.", npc, creature)
			return true
		end
		player:setStorageValue(grodrikStorage, 19)
		npcHandler:say("Here is my favourite axe. Let Eclesius know that I joined his experiment.", npc, creature)
	elseif stage == 19 and MsgContains(message, "dating") then
		npcHandler:say("I have already joined the dating experiment. Please take my axe to Eclesius.", npc, creature)
	elseif stage == 20 then
		npcHandler:say("Eclesius has my axe. I have nothing else to add until he asks me his questions.", npc, creature)
	else
		return true
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
