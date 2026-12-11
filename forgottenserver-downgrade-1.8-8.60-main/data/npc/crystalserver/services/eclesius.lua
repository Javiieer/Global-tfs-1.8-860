local internalNpcName = "Eclesius"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 130,
	lookHead = 0,
	lookBody = 91,
	lookLegs = 12,
	lookFeet = 95,
	lookAddons = 3,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "I'm looking for a new assistant!" },
	{ text = "Err, what was it again that I wanted...?" },
	{ text = "Do come in! Mind the step of the magical door, though." },
	{ text = "I'm so sorry... I promise it won't happen again. Problem is, I can't remember where I made the error..." },
	{ text = "Actually, I STILL prefer inexperienced assistants. They're easier to keep an eye on and don't tend to backstab you." },
	{ text = "So much to do, so much to do... uh... where should I start?" },
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

local hatMissionStorage = PlayerStorageKeys.scatterbrainedSorcerer
local amarieMissionStorage = PlayerStorageKeys.scatterbrainedSorcererAmarie
local grodrikMissionStorage = PlayerStorageKeys.scatterbrainedSorcererGrodrik
local commonAnswerStorage = PlayerStorageKeys.scatterbrainedSorcererCommonAnswer
local amarieQuestionsStorage = PlayerStorageKeys.scatterbrainedSorcererAmarieQuestions
local grodrikQuestionsStorage = PlayerStorageKeys.scatterbrainedSorcererGrodrikQuestions
local bookQuestionStorage = PlayerStorageKeys.scatterbrainedSorcererBookQuestion
local frodoTrailStorage = PlayerStorageKeys.scatterbrainedSorcererFrodoTrail
local xodetTrailStorage = PlayerStorageKeys.scatterbrainedSorcererXodetTrail
local darkHatItemId = 9127 -- Mateuz item catalog: Hat for Eclesius (Dark)
local amarieBookItemId = 9143
local grodrikAxeItemId = 9142
local lovePotionItemId = 9173
local memoryPotionFormulaItemId = 9188

local bookColorQuestions = {
	{ title = "the Great Encyclopedia of the Magiverse", color = "light blue" },
	{ title = "Necromancing at its Most Romantic", color = "light green" },
	{ title = "the Collection of Counterspells against Counterspells", color = "brown" },
	{ title = "Interesting Trivia about Grass Growth", color = "red" },
	{ title = "Mathemagics for Dummies and Forgetful People", color = "dark blue" },
	{ title = "How to Transmute Gold into Lead and Other Useful Conversions", color = "dark green" },
}

local bookColorHints = {
	"The book in the middle of the room is about counter spells.",
	"The book about conversions is not blue.",
	"The Great Encyclopedia is not a big book, and it is not green.",
	"The book next to the broken bottle was not written by a professor.",
	"The light green book was written by a woman.",
	"The book about grass growth is not the colour you might expect.",
}

local function getBookColorPrompt(index)
	local question = bookColorQuestions[index]
	if not question then
		return "That concludes my questioning. I guess now you would like to know whether you succeeded in the mission."
	end
	return string.format("There are six colours: red, brown, light blue, dark blue, light green and dark green. What colour is %s?", question.title)
end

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

	local stage = player:getStorageValue(hatMissionStorage)
	if stage == 11 and player:getStorageValue(commonAnswerStorage) < 1 then
		player:setStorageValue(commonAnswerStorage, math.random(3))
	end
	if MsgContains(message, "mission") then
		if stage < 0 then
			npcHandler:say("I need a new assistant to do a few simple tasks and missions for me. Are you interested?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif stage == 0 then
			npcHandler:say("I need a new hat to complete my favourite outfit. A tailor in Venore may help. Will you take this mission?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif stage == 1 or stage == 2 then
			npcHandler:say("Have you brought me the new hat?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif stage == 3 then
			npcHandler:say("My sandals have become terribly smelly. I need a new pair, and we should make them immune to bad smells. Will you help me?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		elseif stage == 4 then
			npcHandler:say("Did you bring me a pair of sandals?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		elseif stage == 5 then
			npcHandler:say("The sandals must first be disinfected in boiling water. Use them on the large cauldron in my laboratory downstairs, then report back.", npc, creature)
		elseif stage == 6 then
			npcHandler:say("Good, they are clean. Now use my sandals on the fresh corpse of a Skunk and come back to me.", npc, creature)
		elseif stage == 7 then
			npcHandler:say("Now counter that awful smell with a pleasant fragrance. Blueberries, fresh bread or a white flower might do. Use my sandals on one and return.", npc, creature)
		elseif stage == 8 then
			npcHandler:say("That is a wonderfully strange smell! The anti-smell-hex worked. May I have my sandals back?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		elseif stage == 9 then
			npcHandler:say("There is something else you can do for me. I want to match an elf and a dwarf who are looking for a partner. Will you find them and bring me one personal item from each?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		elseif stage == 10 then
			if player:getStorageValue(amarieMissionStorage) == 12 and player:getStorageValue(grodrikMissionStorage) == 19 then
				npcHandler:say("You have found the elf and the dwarf and brought their personal items. Do you think they could get along?", npc, creature)
				npcHandler:setTopic(playerId, 8)
			else
				npcHandler:say("Find Amarie in the Ab'Dendriel library and Grodrik in the Kazordoon tavern. Convince them to join my dating experiment and bring their personal items back to me.", npc, creature)
			end
		elseif stage == 11 then
			if player:getStorageValue(amarieMissionStorage) == 14
				and player:getStorageValue(grodrikMissionStorage) == 21
				and player:getStorageValue(amarieQuestionsStorage) == 255
				and player:getStorageValue(grodrikQuestionsStorage) == 255 then
				npcHandler:say("You have asked both of them all the questions. What do they have in common?", npc, creature)
				npcHandler:setTopic(playerId, 9)
			else
				npcHandler:say("Ask Amarie and Grodrik the same questions from my questionnaire, then tell me what their answers have in common.", npc, creature)
			end
		elseif stage == 12 then
			npcHandler:say("I have prepared two doses of the love potion. Are you ready to take them to Amarie and Grodrik?", npc, creature)
			npcHandler:setTopic(playerId, 10)
		elseif stage == 13 then
			if player:getStorageValue(amarieMissionStorage) == 15 and player:getStorageValue(grodrikMissionStorage) == 22 then
				npcHandler:say("You ruined it! I can see it in your eyes! Who fell in love with you: the dwarf, the elf, or even both?", npc, creature)
				npcHandler:setTopic(playerId, 11)
			else
				npcHandler:say("Make sure both Amarie and Grodrik drank their dose, then report back to me.", npc, creature)
			end
		elseif stage == 14 then
			player:setStorageValue(hatMissionStorage, 15)
			player:setStorageValue(bookQuestionStorage, 1)
			npcHandler:say("I thought your legs could use a break after all that travelling. Let's exercise your brain instead. Tell me the colour of each book, one after another. You can ask me for a hint. " .. getBookColorPrompt(1), npc, creature)
			npcHandler:setTopic(playerId, 12)
		elseif stage == 15 then
			local questionIndex = player:getStorageValue(bookQuestionStorage)
			if questionIndex < 1 then
				questionIndex = 1
				player:setStorageValue(bookQuestionStorage, questionIndex)
			end
			npcHandler:say(getBookColorPrompt(questionIndex), npc, creature)
			if questionIndex < 7 then
				npcHandler:setTopic(playerId, 12)
			else
				npcHandler:setTopic(playerId, 13)
			end
		elseif stage == 16 then
			npcHandler:say("You answered all the book questions correctly. I have another problem: last night at Frodo's tavern I told someone about a formula for a memory potion. Can you find out who it was?", npc, creature)
			npcHandler:setTopic(playerId, 14)
		elseif stage == 17 then
			if player:getStorageValue(frodoTrailStorage) >= 3 and player:getStorageValue(xodetTrailStorage) >= 7 then
				npcHandler:say("You look as if you found out who I talked to. Who was it?", npc, creature)
				npcHandler:setTopic(playerId, 15)
			else
				npcHandler:say("Ask Frodo who I talked to last night, then ask Xodet about the potion and its formula. Report back when you know who heard about it.", npc, creature)
			end
		elseif stage == 18 then
			npcHandler:say("Did you find Xodet's first wand? Bring it to him and remind him of our old friendship.", npc, creature)
		elseif stage == 19 then
			npcHandler:say("Were you successful and did you convince Xodet to hand over the formula?", npc, creature)
			npcHandler:setTopic(playerId, 17)
		elseif stage == 20 then
			npcHandler:say("Thank you for helping me recover the formula. I am preparing the potion now.", npc, creature)
		else
			npcHandler:say("Thank you for helping with my sandals. I will remember your service!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			player:setStorageValue(hatMissionStorage, 1)
			npcHandler:say("Good! Speak to Irmana in Venore about a dark hat, then bring it back to me.", npc, creature)
		else
			npcHandler:say("Come back if you change your mind.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 3 then
		if MsgContains(message, "yes") then
			player:setStorageValue(hatMissionStorage, 0)
			player:addExperience(100, true)
			npcHandler:say("Really? Good, good! Ask me for a mission whenever you are ready.", npc, creature)
		else
			npcHandler:say("Come back if you change your mind.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 7 then
		if MsgContains(message, "yes") then
			if stage ~= 9 then
				npcHandler:say("We should finish the current task before starting another experiment.", npc, creature)
				return true
			end
			player:setStorageValue(hatMissionStorage, 10)
			player:setStorageValue(amarieMissionStorage, 0)
			npcHandler:say("Excellent! Visit Amarie in the Ab'Dendriel library and Grodrik in the Kazordoon tavern. Each should give you a personal item for the experiment.", npc, creature)
		else
			npcHandler:say("Come back when you are ready to help with my experiment.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 8 then
		if MsgContains(message, "yes") or MsgContains(message, "no") then
			if stage ~= 10 or player:getStorageValue(amarieMissionStorage) ~= 12 or player:getStorageValue(grodrikMissionStorage) ~= 19 then
				npcHandler:say("I still need the personal items from both participants.", npc, creature)
				return true
			end
			if player:getItemCount(amarieBookItemId) < 1 or player:getItemCount(grodrikAxeItemId) < 1 then
				npcHandler:say("I need Amarie's book and Grodrik's axe before we can compare them.", npc, creature)
				return true
			end
			if not player:removeItem(amarieBookItemId, 1) then
				npcHandler:say("Please show me Amarie's book again.", npc, creature)
				return true
			end
			if not player:removeItem(grodrikAxeItemId, 1) then
				player:addItem(amarieBookItemId, 1)
				npcHandler:say("Please show me Grodrik's axe as well.", npc, creature)
				return true
			end
			player:setStorageValue(hatMissionStorage, 11)
			player:setStorageValue(amarieMissionStorage, 13)
			player:setStorageValue(grodrikMissionStorage, 20)
			if player:getStorageValue(commonAnswerStorage) < 1 then
				player:setStorageValue(commonAnswerStorage, math.random(3))
			end
			player:setStorageValue(amarieQuestionsStorage, -1)
			player:setStorageValue(grodrikQuestionsStorage, -1)
			npcHandler:say("Either way, we need to learn more before deciding. Find the questionnaire in my library and ask them the same questions.", npc, creature)
		else
			npcHandler:say("Do you think they could get along?", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 9 then
		if stage ~= 11 or player:getStorageValue(amarieQuestionsStorage) ~= 255 or player:getStorageValue(grodrikQuestionsStorage) ~= 255 then
			npcHandler:say("Ask both of them all eight questions first.", npc, creature)
			return true
		end
		local commonAnswers = {
			[1] = { "blue eyes", "their eyes are blue" },
			[2] = { "chocolate", "they like chocolate" },
			[3] = { "yellow", "they like yellow" },
		}
		local answerId = player:getStorageValue(commonAnswerStorage)
		local matched = false
		for _, answer in ipairs(commonAnswers[answerId] or {}) do
			if MsgContains(message, answer) then
				matched = true
				break
			end
		end
		if matched then
			player:setStorageValue(hatMissionStorage, 12)
			npcHandler:say("That is something we can build on. I have prepared a basic love potion; ask me about your mission again when you are ready.", npc, creature)
		else
			npcHandler:say("That is not the similarity I found in their answers. Think about the answers they gave you.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 10 then
		if stage ~= 12 or not MsgContains(message, "yes") then
			npcHandler:say("Come back when you are ready for the two doses.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		local firstPotion = Game.createItem(lovePotionItemId, 1)
		if not firstPotion or player:addItemEx(firstPotion, false) ~= RETURNVALUE_NOERROR then
			if firstPotion then firstPotion:remove() end
			npcHandler:say("Make room in your inventory, then ask me again for the potions.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		local secondPotion = Game.createItem(lovePotionItemId, 1)
		if not secondPotion or player:addItemEx(secondPotion, false) ~= RETURNVALUE_NOERROR then
			if secondPotion then secondPotion:remove() end
			firstPotion:remove()
			npcHandler:say("I cannot give you both doses safely. Make room and ask me again.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		player:setStorageValue(hatMissionStorage, 13)
		npcHandler:say("Here are the two doses. Give Amarie the first and tell her it is milk from a milkbug; tell Grodrik the other is beer. Then return to me.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 11 then
		if stage ~= 13 or player:getStorageValue(amarieMissionStorage) ~= 15 or player:getStorageValue(grodrikMissionStorage) ~= 22 then
			npcHandler:say("Both participants must drink their dose before I can judge the experiment.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		if MsgContains(message, "both") then
			player:addAchievement("Matchmaker")
			player:setStorageValue(hatMissionStorage, 14)
			npcHandler:say("MUAHAHA! My plan worked! You did well. I will make sure you get an extra bonus. Now, let me think about the next step.", npc, creature)
		else
			npcHandler:say("Think about what happened to both of them after they drank the potion.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 12 then
		local questionIndex = player:getStorageValue(bookQuestionStorage)
		if stage ~= 15 or questionIndex < 1 or questionIndex > 6 then
			npcHandler:say("Ask me about your mission when you are ready to continue the book questions.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		if MsgContains(message, "hint") then
			npcHandler:say(bookColorHints[math.random(#bookColorHints)], npc, creature)
			return true
		end
		local question = bookColorQuestions[questionIndex]
		if not MsgContains(message, question.color) then
			npcHandler:say("I don't think that is the colour I remember. You can try again or ask me for a hint. " .. getBookColorPrompt(questionIndex), npc, creature)
			return true
		end
		questionIndex = questionIndex + 1
		player:setStorageValue(bookQuestionStorage, questionIndex)
		if questionIndex <= 6 then
			npcHandler:say("I see. " .. getBookColorPrompt(questionIndex), npc, creature)
		else
			npcHandler:say(getBookColorPrompt(questionIndex), npc, creature)
			npcHandler:setTopic(playerId, 13)
		end
	elseif npcHandler:getTopic(playerId) == 13 then
		if stage ~= 15 or player:getStorageValue(bookQuestionStorage) ~= 7 then
			npcHandler:say("Answer all six book questions first.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		if MsgContains(message, "yes") then
			player:addExperience(1000, true)
			player:setStorageValue(hatMissionStorage, 16)
			npcHandler:say("You answered all the questions correctly. Congratulations! The reward is symbolic, but it is the thought that counts.", npc, creature)
		else
			npcHandler:say("Come back when you are ready to report your answers.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 14 then
		if stage ~= 16 or not MsgContains(message, "yes") then
			npcHandler:say("Come back when you are ready to help me find out who heard about the formula.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		player:setStorageValue(hatMissionStorage, 17)
		player:setStorageValue(frodoTrailStorage, 0)
		player:setStorageValue(xodetTrailStorage, 0)
		npcHandler:say("Thank you. Find out who I talked to last night at Frodo's tavern, then ask that person about the memory potion formula.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 15 then
		if stage ~= 17 or player:getStorageValue(frodoTrailStorage) < 3 or player:getStorageValue(xodetTrailStorage) < 7 then
			npcHandler:say("Please finish asking around first, then tell me who you found.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		if MsgContains(message, "xodet") then
			npcHandler:say("Xodet! We were good friends long ago. I gave him his first wand and taught him magic. Could you look for that wand and take it to him?", npc, creature)
			npcHandler:setTopic(playerId, 16)
		else
			npcHandler:say("I don't think that was the person I spoke to. Who was it?", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 16 then
		if stage ~= 17 or not MsgContains(message, "yes") then
			npcHandler:say("Find Xodet's first wand in the basement of his shop and take it to him.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		player:setStorageValue(hatMissionStorage, 18)
		npcHandler:say("Thank you. I hope you can find it. The shop's basement can be reached through the south-east sewers.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 17 then
		if stage ~= 19 or not MsgContains(message, "yes") then
			npcHandler:say("Come back when you have the formula from Xodet.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		if player:getItemCount(memoryPotionFormulaItemId) < 1 or not player:removeItem(memoryPotionFormulaItemId, 1) then
			npcHandler:say("I don't see the formula. Please bring it to me from Xodet.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		player:addMoney(500)
		player:addExperience(1000, true)
		player:setStorageValue(hatMissionStorage, 20)
		npcHandler:say("Thank you! I will start brewing the potion immediately. Here is your reward.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 4 then
		if MsgContains(message, "yes") then
			player:setStorageValue(hatMissionStorage, 4)
			npcHandler:say("Good! Bring me a pair of ordinary sandals, and we will prepare them together.", npc, creature)
		else
			npcHandler:say("Come back if you change your mind.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 5 then
		if MsgContains(message, "yes") then
			if stage ~= 4 or player:getItemCount(3551) < 1 then
				npcHandler:say("I don't see an ordinary pair of sandals. Please bring one pair.", npc, creature)
				return true
			end
			local markedSandals = Game.createItem(9131, 1)
			if not markedSandals or not player:removeItem(3551, 1) then
				if markedSandals then markedSandals:remove() end
				npcHandler:say("Please show me the ordinary sandals again.", npc, creature)
				return true
			end
			if player:addItemEx(markedSandals, false) ~= RETURNVALUE_NOERROR then
				markedSandals:remove()
				player:addItem(3551, 1)
				npcHandler:say("I could not mark the sandals safely. Please try again after making room.", npc, creature)
				return true
			end
			player:setStorageValue(hatMissionStorage, 5)
			npcHandler:say("There! I put my name on them. Use them on the large cauldron in my laboratory to disinfect them.", npc, creature)
		else
			npcHandler:say("Bring them when you find a pair.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if stage ~= 2 or player:getItemCount(darkHatItemId) < 1 then
				npcHandler:say("I don't see the dark hat yet. Ask Irmana to make one for you.", npc, creature)
				return true
			end
			if not player:removeItem(darkHatItemId, 1) then
				npcHandler:say("Please show me the dark hat again.", npc, creature)
				return true
			end
			player:addMoney(1000)
			player:addExperience(2000, true)
			player:setStorageValue(hatMissionStorage, 3)
			npcHandler:say("It's perfect! Here is your reward. You are my favourite assistant!", npc, creature)
		else
			npcHandler:say("Bring it back when you are ready.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 6 then
		if MsgContains(message, "yes") then
			if stage ~= 8 or not player:removeItem(9131, 1) then
				npcHandler:say("I can't take the sandals yet. Please finish preparing them and bring them back.", npc, creature)
				return true
			end
			player:addMoney(500)
			player:addExperience(2000, true)
			player:setStorageValue(hatMissionStorage, 9)
			npcHandler:say("Thank you, my dear assistant! Here is your reward. We will suffer much less from now on.", npc, creature)
		else
			npcHandler:say("Bring them back when you are ready.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()
	if player:getStorageValue(hatMissionStorage) < 0 then
		if player:getLevel() < 20 then
			npcHandler:setMessage(MESSAGE_GREET, "Hey, you! You look young and eager. I need a new assistant. Are you interested?")
		else
			npcHandler:setMessage(MESSAGE_GREET, "Hey, you! Even though you already seem a bit old, I need a new assistant. Are you interested?")
		end
		npcHandler:setTopic(playerId, 3)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Welcome back, my valued assistant! I may have another mission for you.")
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
