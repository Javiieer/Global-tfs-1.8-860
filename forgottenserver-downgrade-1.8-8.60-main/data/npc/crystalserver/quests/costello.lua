local internalNpcName = "Costello"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 57,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	message = message:lower():match("^%s*(.-)%s*$")
	local quest = player:questKV("white-raven-monastery")

	if message == "fugio" or message == "brother fugio" then
		if quest:get("passage") and not quest:get("investigation") then
			npcHandler:say("Brother Fugio is missing. Will you search the Ghostlands for him?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif message == "diary" then
		if quest:get("diary-returned") then
			npcHandler:say("You have already brought me Brother Fugio's diary.", npc, creature)
		elseif quest:get("investigation") then
			npcHandler:say("Do you want me to inspect a diary?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "holy water") then
		local cStorage = player:getStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline)
		if cStorage == 1 then
			if not quest:get("diary-returned") then
				npcHandler:say("Help us find Brother Fugio's diary before asking for holy water.", npc, creature)
				return true
			end
			npcHandler:say("Who are you to demand holy water from the White Raven Monastery? Who sent you??", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif cStorage == 2 then
			npcHandler:say("I already filled your vial with holy water.", npc, creature)
		end
	elseif MsgContains(message, "amanda") and npcHandler:getTopic(playerId) == 0 then
		if player:getStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline) == 1 then
			npcHandler:say("Ahh, Amanda from Edron sent you! I hope she's doing well. So why did she send you here?", npc, creature)
		end
	elseif message == "yes" then
		if npcHandler:getTopic(playerId) == 1 and quest:get("passage") then
			quest:set("investigation", true)
			npcHandler:setTopic(playerId, 0)
			npcHandler:say("Thank you. Look for Fugio in the caves beneath the Ghostlands. You may now open the warded doors to the catacombs.", npc, creature)
		elseif npcHandler:getTopic(playerId) == 2 and quest:get("investigation") and not quest:get("diary-returned") then
			local diaryCount = player:getItemCount(3212)
			local exchanged = StdModule.exchangeItem(playerId, message, nil, {
				npcHandler = npcHandler,
				requiredItem = 3212,
				rewardItem = 3214,
				text = "This is Fugio's handwriting. Thank you for bringing me his diary. Take this blessed ankh.",
				reset = true,
			})
			if exchanged and player:getItemCount(3212) < diaryCount then
				quest:set("diary-returned", true)
			elseif not exchanged then
				npcHandler:say("Please bring Fugio's diary.", npc, creature)
			end
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		if not MsgContains(message, "amanda") then
			npcHandler:say("I never heard that name and you won't get holy water for some stranger.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end

		if not quest:get("diary-returned") or not player:addItem(133, 1, false) then
			npcHandler:say("Make room for the holy water and ask me again.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		player:setStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline, 2)
		npcHandler:say("Ohh, why didn't you tell me before? Sure you get some holy water if it's for Amanda! Here you are.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif message == "no" and table.contains({ 1, 2 }, npcHandler:getTopic(playerId)) then
		npcHandler:say("Uhm, as you wish.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Welcome, |PLAYERNAME|! Feel free to tell me what has brought you here.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye. Come back soon.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
