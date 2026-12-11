local internalNpcName = "King Tibianus"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 332,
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

local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "fan club membership card") or MsgContains(message, "fan card") then
		if player:getStorageValue(PlayerStorageKeys.isleOfEvilKingReward) == 1 then
			npcHandler:say("You already received your reward for the Fan Club Membership Card.", npc, creature)
			return true
		end
		if player:getItemCount(9391) < 1 then
			npcHandler:say("A Fan Club Membership Card? Bring it to me and I shall see what can be done.", npc, creature)
			return true
		end

		local reward = Game.createItem(9389, 1) -- Fan Doll of King Tibianus
		if not reward or player:addItemEx(reward, false) ~= RETURNVALUE_NOERROR then
			if reward then
				reward:remove()
			end
			npcHandler:say("Make room for your reward, then show me the card again.", npc, creature)
			return true
		end

		player:removeItem(9391, 1)
		player:addExperience(6666, true)
		player:addAchievement("King Fan")
		player:setStorageValue(PlayerStorageKeys.isleOfEvilKingReward, 1)
		npcHandler:say("A fan of mine! A most impressive card. Accept this doll as a token of royal gratitude.", npc, creature)
		return true
	end

	local questline = player:getStorageValue(TheNewFrontier.Questline)
	local mission = player:getStorageValue(TheNewFrontier.Mission05.KingTibianus)
	if MsgContains(message, "farmine") and questline == 14 then
		if mission == 1 then
			npcHandler:say("Ah, I vaguely remember that our little allies were eager to build some base. So speak up, what do you want?", npc, creature)
			npcHandler:setTopic(playerId, 10)
		elseif mission == 2 then
			npcHandler:say("Do you have anything that might change my mind?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		elseif mission == 3 then
			npcHandler:say("I have already sent support to our allies in Farmine. Thank you for helping them.", npc, creature)
		end
	elseif (MsgContains(message, "flatter") or MsgContains(message, "impress") or MsgContains(message, "reason"))
		and questline == 14
		and mission == 1
		and npcHandler:getTopic(playerId) == 10
	then
		if MsgContains(message, "flatter") then
			npcHandler:say("Indeed, indeed. Without the help of Thais, our allies stand no chance! Well, I'll send some money to support their cause.", npc, creature)
		elseif MsgContains(message, "impress") then
			npcHandler:say("Well, the things you tell me about the usefulness of this mine seem a bit exaggerated. Admittedly, it would be a shame though if we weren't participating in gaining all those treasures. I'll send some help to our allies.", npc, creature)
		else
			npcHandler:say("Admittedly, we made some promises. My honour obliges me to fulfil these promises even if I'm not convinced that this is a good idea.", npc, creature)
		end
		player:setStorageValue(TheNewFrontier.Mission05.KingTibianus, 3)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 6 then
		if questline == 14 and mission == 2 then
			if player:removeItem(10009, 1) then
				npcHandler:say("Ah, I vaguely remember that our little allies were eager to build some base. So speak up, what do you want?", npc, creature)
				player:setStorageValue(TheNewFrontier.Mission05.KingTibianus, 1)
				npcHandler:setTopic(playerId, 10)
			else
				npcHandler:say("I will reconsider our negotiations if you bring me a Flask of Crown Polisher.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif (MsgContains(message, "plea") or MsgContains(message, "threaten") or MsgContains(message, "bluff"))
		and questline == 14
		and mission == 1
		and npcHandler:getTopic(playerId) == 10
	then
		if MsgContains(message, "plea") then
			npcHandler:say("I'm sorry but I have obligations to my people. I cannot spend money needed here to finance some shaky project.", npc, creature)
		elseif MsgContains(message, "threaten") then
			npcHandler:say("How dare you? I'm the sovereign of a vast realm. I don't bow to any threats! Out of my eyes before I have you executed to make an example!", npc, creature)
		else
			npcHandler:say("You must take me for a fool. We have our eyes and ears everywhere and we are well aware that you are lying to us! Get out of my sight!", npc, creature)
		end
		player:setStorageValue(TheNewFrontier.Mission05.KingTibianus, 2)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end
-- Promotion
local node1 = keywordHandler:addKeyword({ "promot" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = "I can promote you for 20000 gold coins. Do you want me to promote you?",
})
node1:addChildKeyword({ "yes" }, StdModule.promotePlayer, {
	npcHandler = npcHandler,
	cost = 20000,
	level = 20,
	text = "Congratulations! You are now promoted.",
})
node1:addChildKeyword({ "no" }, StdModule.say, {
	npcHandler = npcHandler,
	onlyFocus = true,
	text = "Alright then, come back when you are ready.",
	reset = true,
})
-- Basic
keywordHandler:addKeyword({ "eremo" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "It is said that he lives on a small island near Edron. Maybe the people there know more about him.",
})
keywordHandler:addKeyword({ "job" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I am your sovereign, King Tibianus III, and it's my duty to uphold {justice} and provide guidance for my subjects.",
})
keywordHandler:addKeyword({ "justice" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I try my best to be just and fair to our citizens. The army and the {TBI} are a great help in fulfilling this duty.",
})
keywordHandler:addKeyword({ "name" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Preposterous! You must know the name of your own King!",
})
keywordHandler:addKeyword({ "news" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The latest news is usually brought to our magnificent town by brave adventurers. They recount tales of their journeys at Frodo's tavern.",
})
keywordHandler:addKeyword({ "how", "are", "you" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Thank you, I'm fine.",
})
keywordHandler:addKeyword({ "castle" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Rain Castle is my home.",
})
keywordHandler:addKeyword({ "sell" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Sell? Sell what? My kingdom isn't for sale!",
})
keywordHandler:addKeyword({ "god" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Honour the Gods and above all pay your {taxes}.",
})
keywordHandler:addKeyword({ "zathroth" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Please ask a priest about the gods.",
})
keywordHandler:addKeyword({ "citizen" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The citizens of Tibia are my subjects. Ask the old monk Quentin if you want to learn more about them.",
})
keywordHandler:addKeyword({ "sam" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "He is a skilled blacksmith and a loyal subject.",
})
keywordHandler:addKeyword({ "frodo" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "He is the owner of Frodo's Hut and a faithful tax-payer.",
})
keywordHandler:addKeyword({ "gorn" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "He was once one of Tibia's greatest fighters. Now he sells equipment.",
})
keywordHandler:addKeyword({ "benjamin" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "He was once my greatest general. Now he is very old and senile so we assigned him to work for the Royal Tibia Mail.",
})
keywordHandler:addKeyword({ "noodles" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The royal poodle Noodles is my greatest {treasure}!",
})
keywordHandler:addKeyword({ "ferumbras" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "He is a follower of the evil God Zathroth and responsible for many attacks on us. Kill him on sight!",
})
keywordHandler:addKeyword({ "bozo" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "He is my royal jester and cheers me up now and then.",
})
keywordHandler:addKeyword({ "treasure" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The royal poodle Noodles is my greatest treasure!",
})
keywordHandler:addKeyword({ "monster" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Go and hunt them! For king and country!",
})
keywordHandler:addKeyword({ "help" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Visit Quentin the monk for help.",
})
keywordHandler:addKeyword({ "sewer" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "What a disgusting topic!",
})
keywordHandler:addKeyword({ "dungeon" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Dungeons are no places for kings.",
})
keywordHandler:addKeyword({ "equipment" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Feel free to buy it in our town's fine shops.",
})
keywordHandler:addKeyword({ "food" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Ask the royal cook for some food.",
})
keywordHandler:addKeyword({ "tax collector" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "That tax collector is the bane of my life. He is so lazy. I bet you haven't payed any taxes at all.",
})
keywordHandler:addKeyword({ "king" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I am the king, so watch what you say!",
})
keywordHandler:addKeyword({ "army" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Ask the soldiers about that.",
})
keywordHandler:addKeyword({ "shop" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Visit the shops of our merchants and craftsmen.",
})
keywordHandler:addKeyword({ "guild" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The four major guilds are the knights, the paladins, the druids, and the sorcerers.",
})
keywordHandler:addKeyword({ "minotaur" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Vile monsters, but I must admit they are strong and sometimes even cunning ... in their own bestial way.",
})
keywordHandler:addKeyword({ "good" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The forces of good are hard pressed in these dark times.",
})
keywordHandler:addKeyword({ "evil" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "We need all strength we can muster to smite evil!",
})
keywordHandler:addKeyword({ "order" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "We need order to survive!",
})
keywordHandler:addKeyword({ "chaos" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Chaos arises from selfishness.",
})
keywordHandler:addKeyword({ "excalibug" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "It's the sword of the Kings. If you return this weapon to me I will {reward} you beyond your wildest dreams.",
})
keywordHandler:addKeyword({ "reward" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Well, if you want a reward, go on a quest to bring me Excalibug!",
})
keywordHandler:addKeyword({ "chester" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "A very competent person. A little nervous but very competent.",
})
keywordHandler:addKeyword({ "tbi" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "This organisation is an essential tool for holding our enemies in check. Its headquarter is located in the bastion in the northwall.",
})
keywordHandler:addKeyword({ "tibia" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Soon the whole land will be ruled by me once again!",
})
keywordHandler:addAliasKeyword({ "land" })
keywordHandler:addKeyword({ "harkath" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Harkath Bloodblade is the general of our glorious {army}.",
})
keywordHandler:addAliasKeyword({ "bloodblade" })
keywordHandler:addAliasKeyword({ "general" })
keywordHandler:addKeyword({ "quest" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "I will call for heroes as soon as the need arises again and then reward them appropriately.",
})
keywordHandler:addAliasKeyword({ "mission" })
keywordHandler:addKeyword({ "gold" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "To pay your taxes, visit the royal tax collector.",
})
keywordHandler:addAliasKeyword({ "money" })
keywordHandler:addAliasKeyword({ "tax" })
keywordHandler:addAliasKeyword({ "collector" })
keywordHandler:addKeyword({ "time" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "It's a time for heroes!",
})
keywordHandler:addAliasKeyword({ "hero" })
keywordHandler:addAliasKeyword({ "adventurer" })
keywordHandler:addKeyword({ "enemy" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Our enemies are numerous. The evil minotaurs, Ferumbras, and the renegade city of Carlin to the north are just some of them.",
})
keywordHandler:addAliasKeyword({ "enemies" })
keywordHandler:addKeyword({ "carlin" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "They dare to reject my reign over the whole continent!",
})
keywordHandler:addKeyword({ "thais" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Our beloved city has some fine shops, guildhouses and a modern sewerage system.",
})
keywordHandler:addAliasKeyword({ "city" })
keywordHandler:addKeyword({ "merchant" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "Ask around about them.",
})
keywordHandler:addAliasKeyword({ "craftsmen" })
keywordHandler:addKeyword({ "paladin" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The paladins are great protectors for Thais.",
})
keywordHandler:addAliasKeyword({ "elane" })
keywordHandler:addKeyword({ "knight" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The brave knights are necessary for human survival in Thais.",
})
keywordHandler:addAliasKeyword({ "gregor" })
keywordHandler:addKeyword({ "sorcerer" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "The magic of the sorcerers is a powerful tool to smite our enemies.",
})
keywordHandler:addAliasKeyword({ "muriel" })
keywordHandler:addKeyword({ "druid" }, StdModule.say, {
	npcHandler = npcHandler,
	text = "We need the druidic healing powers to fight evil.",
})
keywordHandler:addAliasKeyword({ "marvik" })

-- Greeting message
keywordHandler:addGreetKeyword({ "hail king" }, {
	npcHandler = npcHandler,
	text = "I greet thee, my loyal subject |PLAYERNAME|.",
})
keywordHandler:addGreetKeyword({ "salutations king" }, {
	npcHandler = npcHandler,
	text = "I greet thee, my loyal subject |PLAYERNAME|.",
})

npcHandler:setMessage(MESSAGE_WALKAWAY, "How rude!")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
