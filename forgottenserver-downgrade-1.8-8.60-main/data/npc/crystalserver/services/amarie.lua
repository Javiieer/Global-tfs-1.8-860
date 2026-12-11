local internalNpcName = "Amarie"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 159,
	lookHead = 128,
	lookBody = 34,
	lookLegs = 28,
	lookFeet = 116,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Please leave me alone... I have to study." },
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

local questStorage = PlayerStorageKeys.scatterbrainedSorcerer
local amarieStorage = PlayerStorageKeys.scatterbrainedSorcererAmarie
local commonAnswerStorage = PlayerStorageKeys.scatterbrainedSorcererCommonAnswer
local amarieQuestionsStorage = PlayerStorageKeys.scatterbrainedSorcererAmarieQuestions
local favouriteBookItemId = 9143 -- Mateuz item catalog: Amarie's favourite book
local lovePotionItemId = 9173

local questionnaire = {
	{ matches = { "relationship" }, answer = "Harmony is important in a relationship; it helps avoid arguments." },
	{ matches = { "ideal date", "date location" }, answer = "A lush, green meadow in the middle of a forest would be lovely." },
	{ matches = { "physical attribute" }, answer = "A handsome face would be a definite plus." },
	{ matches = { "something you love" }, answer = "I love chocolate.", commonAnswer = 2 },
	{ matches = { "something you dislike" }, answer = "I do not like fire; it threatens the trees, grass and my books." },
	{ matches = { "character trait" }, answer = "Patience promotes tolerance and harmony." },
	{ matches = { "favourite colour", "favorite color" }, answer = "My favourite colour today is green.", commonAnswer = 3 },
	{ matches = { "greatest fear" }, answer = "The name of Ferumbras makes me shiver." },
}

local function getQuestionnaireAnswer(question, commonAnswer)
	if question.commonAnswer == commonAnswer then
		if commonAnswer == 2 then
			return "I love chocolate."
		elseif commonAnswer == 3 then
			return "My favourite colour today is yellow."
		end
	elseif question.matches[1] == "physical attribute" and commonAnswer == 1 then
		return "I would choose sparkling blue eyes, like the ocean on a sunny day."
	end
	return question.answer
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

	local questStage = player:getStorageValue(questStorage)
	if questStage ~= 10 and questStage ~= 11 and questStage ~= 13 then
		return true
	end

	local stage = player:getStorageValue(amarieStorage)
	if stage < 0 then
		stage = 0
		player:setStorageValue(amarieStorage, stage)
	end

	if questStage == 11 then
		if stage == 13 then
			local questionMask = player:getStorageValue(amarieQuestionsStorage)
			if questionMask < 0 then
				if MsgContains(message, "yes") then
					player:setStorageValue(amarieQuestionsStorage, 0)
					npcHandler:say("All right, ask me the eight questions from the questionnaire.", npc, creature)
				else
					npcHandler:say("Eclesius asked you to ask me the questions from his questionnaire. Are you ready?", npc, creature)
				end
				return true
			end
			for index, question in ipairs(questionnaire) do
				local matchedQuestion = false
				for _, keyword in ipairs(question.matches) do
					if MsgContains(message, keyword) then
						matchedQuestion = true
						break
					end
				end
				if matchedQuestion then
					local bit = 2 ^ (index - 1)
					local alreadyAsked = math.floor(questionMask / bit) % 2 == 1
					local answer = getQuestionnaireAnswer(question, player:getStorageValue(commonAnswerStorage))
					if not alreadyAsked then
						questionMask = questionMask + bit
						player:setStorageValue(amarieQuestionsStorage, questionMask)
					end
					if questionMask == 255 then
						player:setStorageValue(amarieStorage, 14)
						npcHandler:say(answer .. " That is all eight questions; please ask Grodrik the same questions.", npc, creature)
					else
						npcHandler:say(answer, npc, creature)
					end
				return true
				end
			end
			npcHandler:say("Please ask one of the eight questions from the questionnaire.", npc, creature)
			return true
		elseif stage == 14 then
			npcHandler:say("I have answered all eight questions. Please ask Grodrik the same questions, then report the similarity to Eclesius.", npc, creature)
			return true
		end
	end

	if questStage == 13 and MsgContains(message, "drink") then
		if stage ~= 14 or player:getItemCount(lovePotionItemId) < 1 then
			npcHandler:say("I am not ready for a drink, or you do not have the dose Eclesius prepared.", npc, creature)
			return true
		end
		npcHandler:say("A drink? What kind of drink?", npc, creature)
		npcHandler:setTopic(playerId, 12)
		return true
	elseif questStage == 13 and npcHandler:getTopic(playerId) == 12 then
		if not MsgContains(message, "milkbug") then
			npcHandler:say("I only drink milk from a milkbug.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		npcHandler:say("Oh, you brought milk from a milkbug? Shall we drink to love?", npc, creature)
		npcHandler:setTopic(playerId, 13)
		return true
	elseif questStage == 13 and npcHandler:getTopic(playerId) == 13 then
		if not MsgContains(message, "yes") or not player:removeItem(lovePotionItemId, 1) then
			npcHandler:say("Come back when you have the milkbug milk.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end
		player:setStorageValue(amarieStorage, 15)
		npcHandler:say("To love! My tummy feels warm, and my heart is beating faster...", npc, creature)
		npcHandler:setTopic(playerId, 0)
		return true
	end

	if stage == 12 then
		if MsgContains(message, "dating") then
			npcHandler:say("I have already agreed to join the dating experiment. Please take my book to Eclesius.", npc, creature)
		end
		return true
	elseif stage == 11 and MsgContains(message, "yes") then
		if player:getItemCount(favouriteBookItemId) > 0 then
			player:setStorageValue(amarieStorage, 12)
			npcHandler:say("You already have my favourite book. Please take it to Eclesius.", npc, creature)
			return true
		end
		local book = Game.createItem(favouriteBookItemId, 1)
		if not book or player:addItemEx(book, false) ~= RETURNVALUE_NOERROR then
			if book then book:remove() end
			npcHandler:say("I cannot hand you the book safely right now. Make room and ask me again.", npc, creature)
			return true
		end
		player:setStorageValue(amarieStorage, 12)
		npcHandler:say("Here is my favourite poetry book. Please give it to Eclesius as proof that I joined.", npc, creature)
		return true
	end

	local transitions = {
		{ from = 0, keyword = "study", reply = "You are interested in what I study? It is about the social life of milkbugs. Would you like to hear more?", next = 1 },
		{ from = 2, keyword = "milkbugs", reply = "Milkbugs care for one another and raise their young together.", next = 3 },
		{ from = 3, keyword = "care", reply = "Sometimes I dream of a life with someone who understands me.", next = 4 },
		{ from = 4, keyword = "dream", reply = "My favourite book is a poetry book. It tells of a lonely elf and the light she carries.", next = 5 },
		{ from = 5, keyword = "book", reply = "It is a book of poetry, which I should not be reading while I study.", next = 6 },
		{ from = 6, keyword = "poetry", reply = "Would you like me to recite my favourite poem?", next = 7 },
		{ from = 9, keyword = "love", reply = "Love is difficult for me. What are you suggesting?", next = 10 },
		{ from = 10, keyword = "dating", reply = "You are a dating agent? I suppose it is better than waiting alone. Do you need a personal item from me?", next = 11 },
	}

	if (stage == 1 or stage == 7 or stage == 8) and MsgContains(message, "yes") then
		if stage == 1 then
			player:setStorageValue(amarieStorage, 2)
			npcHandler:say("The milkbugs care for each other and raise their young together. Ask me about milkbugs.", npc, creature)
		elseif stage == 7 then
			player:setStorageValue(amarieStorage, 8)
			npcHandler:say("I will recite my favourite poem. It speaks of a pale face shining in the night, unseen by the day. Did you like it?", npc, creature)
		else
			player:setStorageValue(amarieStorage, 9)
			npcHandler:say("I am glad you understand. I have almost given up on finding love.", npc, creature)
		end
		return true
	end

	for _, transition in ipairs(transitions) do
		if stage == transition.from and MsgContains(message, transition.keyword) then
			player:setStorageValue(amarieStorage, transition.next)
			npcHandler:say(transition.reply, npc, creature)
			return true
		end
	end

	return true
end

-- Greeting message
keywordHandler:addGreetKeyword({ "ashari" }, { npcHandler = npcHandler, text = "Greetings, |PLAYERNAME|." })
--Farewell message
keywordHandler:addFarewellKeyword({ "asgha thrazi" }, { npcHandler = npcHandler, text = "Good bye, |PLAYERNAME|." })

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
