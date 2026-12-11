local internalNpcName = "Santa Claus"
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
	lookHead = 0,
	lookBody = 112,
	lookLegs = 93,
	lookFeet = 95,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

local presentStorage = 840293
local blazebringerMountId = 9

local talkState = {}
npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

local normalItems = {
	{ 7439, 7440, 7443 },
	{ 3599, 6507 },
	{ 3599, 6508 },
	{ 3599, 6506 },
	{ 3599, 2995 },
	{ 3599, 2992 },
	{ 3051, 3097, 3098 },
	{ 10310 },
	{ 3039 },
	{ 3036 },
}

local semiRareItems = {
	{ 3057 },
	{ 9040 },
	{ 9058 },
	{ 5080 },
}

local rareItems = {
	{ 2991 },
	{ 5919 },
	{ 6567 },
	{ 10338 },
	{ 10339 },
	{ 6566 },
	{ 2993 },
}

local veryRareItems = {
	{ 3570 },
	{ 3001 },
	{ 3553 },
	{ 9604 },
	{ 5809 },
}

local function getReward()
	local rewardTable = {}
	local random = math.random(100)
	if random <= 90 then
		rewardTable = normalItems
	elseif random <= 70 then
		rewardTable = semiRareItems
	elseif random <= 30 then
		rewardTable = rareItems
	elseif random <= 10 then
		rewardTable = veryRareItems
	end

	-- The historical probabilities for these tiers are not documented in the
	-- 8.60 guide. Keep the current tier thresholds unchanged until verified, but
	-- avoid an empty-table error for rolls that match no branch.
	if #rewardTable == 0 then
		rewardTable = normalItems
	end

	local rewardItem = rewardTable[math.random(#rewardTable)]
	return rewardItem
end

local function isChristmasPeriod()
	local monthDay = tonumber(os.date("%m%d"))
	return monthDay >= 1212 and monthDay <= 1231
end

local function getPresentClaimYear(player)
	local value = player:getStorageValue(presentStorage)
	if value <= 0 then
		return nil
	end

	-- The previous Mateuz handler stored 1 permanently. Treat that legacy flag
	-- as a claim for this event year, then migrate to an explicit year on success.
	if value == 1 then
		return tonumber(os.date("%Y"))
	end

	-- Alkurius variants stored os.time() + one day as a cooldown. Normalize it
	-- back to the year in which that claim was made.
	if value > 1000000000 then
		return tonumber(os.date("%Y", value - 86400))
	end

	return value
end

local function creatureSayCallback(npc, creature, type, message)
	local talkUser = NPCHANDLER_CONVBEHAVIOR == CONVERSATION_DEFAULT and 0 or creature
	local player = Player(creature)
	if not player then
		return true
	end

	if MsgContains(message, "very special present") or MsgContains(message, "blazebringer") then
		if not isChristmasPeriod() then
			npcHandler:say("Come back between December 12 and December 31.", npc, creature)
			return false
		end

		if not player:hasAchievement("True Lightbearer") then
			npcHandler:say("You have not lit all ten Lightbringer's Basins.", npc, creature)
			return false
		end

		if player:hasMount(blazebringerMountId) then
			npcHandler:say("You already received this special present.", npc, creature)
			return false
		end

		if player:addMount(blazebringerMountId) then
			npcHandler:say("Here is your very special present: the Blazebringer!", npc, creature)
		else
			npcHandler:say("I cannot give you this present right now. Please try again later.", npc, creature)
		end
		return false
	end

	if MsgContains(message, "present") then
		if not isChristmasPeriod() then
			npcHandler:say("Come back between December 12 and December 31.", npc, creature)
			return false
		end

		local currentYear = tonumber(os.date("%Y"))
		if getPresentClaimYear(player) == currentYear then
			npcHandler:say("You already got your present! Don't be greedy!", npc, creature)
			return false
		end

		local reward = getReward()
		local present = Game.createItem(6510, 1)
		local container = present and Container(present:getUniqueId())
		if not container then
			if present then
				present:remove()
			end
			npcHandler:say("I cannot prepare your present right now. Please try again.", npc, creature)
			return false
		end

		for i = 1, #reward do
			local itemId = reward[i]
			local count = (itemId == 2992 or itemId == 3599) and 10 or 1
			if not container:addItem(itemId, count) then
				present:remove()
				npcHandler:say("I cannot prepare your present right now. Please try again.", npc, creature)
				return false
			end
		end

		if player:addItemEx(present, false) ~= RETURNVALUE_NOERROR then
			present:remove()
			npcHandler:say("Please make room in your inventory and ask me again.", npc, creature)
			return false
		end

		player:setStorageValue(presentStorage, currentYear)
		npcHandler:say("Here is your present! Enjoy!", npc, creature)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
