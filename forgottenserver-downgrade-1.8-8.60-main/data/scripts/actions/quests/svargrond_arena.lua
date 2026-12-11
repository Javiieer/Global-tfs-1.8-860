-- Barbarian Arena, based on the 8.60 Alkurius transitions and the Mateuz map.
-- Item IDs below are Mateuz IDs from the active ClientID map, not source IDs.
local arenaStorage = {
	Arena = 1100,
	Pit = 13100,
	QuestLog = { 50140, 50141, 50142 },
	Reward = { 26300, 27300, 28300 },
	RewardDoor = { 26101, 27101, 28101 },
	Trophy = { 1103, 1105, 1107 },
}

local arenaNames = { "Greenhorn", "Scrapper", "Warlord" }
local arenaMonsters = {
	{
		"frostfur", "bloodpaw", "bovinus", "achad", "colerian the barbarian",
		"the hairy one", "axeitus headbanger", "rocky", "cursed gladiator", "orcus the cruel",
	},
	{
		"avalanche", "kreebosh the exile", "the dark dancer", "the hag", "slim",
		"grimgor guteater", "drasilla", "spirit of earth", "spirit of water", "spirit of fire",
	},
	{
		"webster", "darakan the executioner", "norgle glacierbeard", "the pit lord", "svoren the mad",
		"the masked marauder", "gnorre chyllson", "fallen mooh'tah master ghar", "deathbringer", "the obliverator",
	},
}

local firstPit = {
	fromPos = { x = 32205, y = 31094, z = 7 },
	toPos = { x = 32214, y = 31103, z = 7 },
	center = { x = 32210, y = 31098, z = 7 },
	pillar = { x = 32204, y = 31098, z = 7 },
	tp = { x = 32204, y = 31098, z = 7 },
	summon = { x = 32210, y = 31100, z = 7 },
}

local pitOffsets = {
	{ 0, 0, 0 }, { -14, 0, 0 }, { -28, 0, 0 }, { -42, 0, 0 }, { -35, -14, 0 },
	{ -21, -14, 0 }, { -7, -14, 0 }, { -14, -28, 0 }, { -28, -28, 0 }, { -21, -42, 0 },
}

local function offsetPosition(position, offset, centerAdjust)
	return {
		x = position.x + offset[1],
		y = position.y + offset[2] + (centerAdjust or 0),
		z = position.z + offset[3],
	}
end

local pits = {}
for pitId, offset in ipairs(pitOffsets) do
	local yAdjust = pitId == 10 and 1 or 0
	pits[pitId] = {
		fromPos = offsetPosition(firstPit.fromPos, offset),
		toPos = offsetPosition(firstPit.toPos, offset),
		center = offsetPosition(firstPit.center, offset, yAdjust),
		pillar = offsetPosition(firstPit.pillar, offset, yAdjust),
		tp = offsetPosition(firstPit.tp, offset, yAdjust),
		summon = offsetPosition(firstPit.summon, offset, yAdjust),
	}
end

local KICK_POSITION = Position(32251, 31098, 6)
local REWARD_POSITION = Position(32222, 31080, 6)
local PILLAR_ITEM_ID = 1841 -- Mateuz blue shrine stone; Alkurius 1354.
local TELEPORT_ITEM_ID = 1949 -- Mateuz magic forcefield; Alkurius 5023.
local PILLAR_TELEPORT_AID = 25200
local ARENA_ENTRY_AID = 25100
local ARENA_EXIT_AID = 25300
local ARENA_TIMEOUT_MS = 10 * 60 * 1000
local cowardCondition = Condition(CONDITION_OUTFIT)
cowardCondition:setTicks(120000)
cowardCondition:setOutfit({ lookType = 111 })

local sessionToken = {}

local function cancelSession(playerId)
	sessionToken[playerId] = (sessionToken[playerId] or 0) + 1
end

local function scheduleKick(player, pitId)
	local playerId = player:getId()
	local token = (sessionToken[playerId] or 0) + 1
	sessionToken[playerId] = token
	addEvent(function(cid, expectedToken, expectedPit)
		local currentPlayer = Player(cid)
		if not currentPlayer or sessionToken[cid] ~= expectedToken
			or currentPlayer:getStorageValue(arenaStorage.Pit) ~= expectedPit then
			return
		end
		currentPlayer:setStorageValue(arenaStorage.Pit, -1)
		currentPlayer:teleportTo(KICK_POSITION)
		KICK_POSITION:sendMagicEffect(CONST_ME_TELEPORT)
		currentPlayer:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your time in the arena ran out.")
		cancelSession(cid)
	end, ARENA_TIMEOUT_MS, playerId, token, pitId)
end

local function getPitOccupant(pitId, ignorePlayer)
	local pit = pits[pitId]
	if not pit then
		return nil
	end
	local center = Position(pit.center.x, pit.center.y, pit.center.z)
	local spectators = Game.getSpectators(center, false, true, 5, 5, 5, 5)
	for _, spectator in ipairs(spectators) do
		if spectator:isPlayer() and spectator:getId() ~= ignorePlayer:getId() then
			return spectator
		end
	end
	return nil
end

local function resetPit(pitId)
	local pit = pits[pitId]
	if not pit then
		return false
	end
	local position = Position(pit.pillar.x, pit.pillar.y, pit.pillar.z)
	local tile = Tile(position)
	if not tile then
		return false
	end
	local spectators = Game.getSpectators(Position(pit.center.x, pit.center.y, pit.center.z), false, false, 5, 5, 5, 5)
	for _, spectator in ipairs(spectators) do
		if spectator:isMonster() then
			spectator:remove()
		end
	end
	local teleport = tile:getItemById(TELEPORT_ITEM_ID)
	if teleport and teleport:getActionId() == PILLAR_TELEPORT_AID then
		teleport:remove()
	end
	if not tile:getItemById(PILLAR_ITEM_ID) then
		Game.createItem(PILLAR_ITEM_ID, 1, position)
	end
	return tile:getItemById(PILLAR_ITEM_ID) ~= nil
end

local function startPit(player, pitId, fromPosition)
	local arenaId = player:getStorageValue(arenaStorage.Arena)
	local pit = pits[pitId]
	local monsterName = arenaMonsters[arenaId] and arenaMonsters[arenaId][pitId]
	if not pit or not monsterName then
		player:teleportTo(fromPosition, true)
		return false
	end

	local occupant = getPitOccupant(pitId, player)
	if occupant then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, occupant:getName() .. " is already fighting in this arena room. Please wait.")
		player:teleportTo(fromPosition, true)
		return false
	end

	if not resetPit(pitId) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The arena room is not ready. Please report this to an administrator.")
		player:teleportTo(fromPosition, true)
		return false
	end

	local monster = Game.createMonster(monsterName, Position(pit.summon.x, pit.summon.y, pit.summon.z), false, true)
	if not monster then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The arena opponent could not be summoned. Please report this to an administrator.")
		player:setStorageValue(arenaStorage.Pit, -1)
		player:teleportTo(fromPosition, true)
		return false
	end

	player:teleportTo(Position(pit.center.x, pit.center.y, pit.center.z))
	player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	player:say("FIGHT!", TALKTYPE_MONSTER_SAY)
	scheduleKick(player, pitId)
	return true
end

local enterArena = MoveEvent()
function enterArena.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local pitId = player:getStorageValue(arenaStorage.Pit)
	local arenaId = player:getStorageValue(arenaStorage.Arena)
	if pitId < 1 or pitId > 10 or not arenaMonsters[arenaId] then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You cannot enter without Halvar's permission.")
		player:teleportTo(fromPosition, true)
		return true
	end
	startPit(player, pitId, fromPosition)
	return true
end
enterArena:type("stepin")
enterArena:aid(ARENA_ENTRY_AID)
enterArena:register()

local pitTeleports = MoveEvent()
function pitTeleports.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	local playerId = player:getId()
	local aid = item:getActionId()
	if aid == ARENA_EXIT_AID then
		player:setStorageValue(arenaStorage.Pit, -1)
		cancelSession(playerId)
		player:addCondition(cowardCondition)
		player:teleportTo(KICK_POSITION)
		KICK_POSITION:sendMagicEffect(CONST_ME_TELEPORT)
		player:say("Coward!", TALKTYPE_MONSTER_SAY)
		return true
	end

	local pitId = player:getStorageValue(arenaStorage.Pit)
	local arenaId = player:getStorageValue(arenaStorage.Arena)
	if aid ~= PILLAR_TELEPORT_AID or not arenaMonsters[arenaId] then
		player:teleportTo(fromPosition, true)
		return true
	end
	if pitId > 10 then
		player:setStorageValue(arenaStorage.Pit, 0)
		cancelSession(playerId)
		player:teleportTo(REWARD_POSITION)
		REWARD_POSITION:sendMagicEffect(CONST_ME_TELEPORT)
		player:setStorageValue(arenaStorage.Arena, arenaId + 1)
		player:setStorageValue(arenaStorage.RewardDoor[arenaId], 1)
		player:setStorageValue(arenaStorage.QuestLog[arenaId], 2)
		player:addAchievement(arenaId == 3 and "Warlord of Svargrond" or arenaNames[arenaId])
		player:sendTextMessage(MESSAGE_STATUS_CONSOLE_ORANGE, "You completed the " .. arenaNames[arenaId] .. " arena. Choose one reward in its reward room.")
		return true
	end
	if pitId < 1 or pitId > 10 then
		player:teleportTo(fromPosition, true)
		return true
	end
	cancelSession(playerId)
	startPit(player, pitId, fromPosition)
	return true
end
pitTeleports:type("stepin")
pitTeleports:aid(ARENA_EXIT_AID, PILLAR_TELEPORT_AID)
pitTeleports:register()

local arenaKill = CreatureEvent("SvargrondArenaKill")
function arenaKill.onKill(creature, target)
	local player = creature:getPlayer()
	local monster = target:getMonster()
	if not player or not monster then
		return true
	end
	local pitId = player:getStorageValue(arenaStorage.Pit)
	local arenaId = player:getStorageValue(arenaStorage.Arena)
	if pitId < 1 or pitId > 10 or not arenaMonsters[arenaId]
		or monster:getName():lower() ~= arenaMonsters[arenaId][pitId] then
		return true
	end

	local pit = pits[pitId]
	local pillarTile = Tile(Position(pit.pillar.x, pit.pillar.y, pit.pillar.z))
	local pillar = pillarTile and pillarTile:getItemById(PILLAR_ITEM_ID) or nil
	if not pillar then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The arena pillar is missing; the fight was not advanced. Please report this to an administrator.")
		return true
	end
	pillar:remove()
	local teleport = Game.createItem(TELEPORT_ITEM_ID, 1, Position(pit.tp.x, pit.tp.y, pit.tp.z))
	if not teleport then
		Game.createItem(PILLAR_ITEM_ID, 1, Position(pit.pillar.x, pit.pillar.y, pit.pillar.z))
		return true
	end
	teleport:setActionId(PILLAR_TELEPORT_AID)
	pitId = pitId + 1
	player:setStorageValue(arenaStorage.Pit, pitId)
	player:say("Victory! Head through the new teleporter to the next room.", TALKTYPE_MONSTER_SAY)
	return true
end
arenaKill:register()

local arenaLogin = CreatureEvent("SvargrondArenaLogin")
function arenaLogin.onLogin(player)
	player:registerEvent("SvargrondArenaKill")
	player:registerEvent("SvargrondArenaDeath")
	player:registerEvent("SvargrondArenaLogout")
	return true
end
arenaLogin:register()

local arenaDeath = CreatureEvent("SvargrondArenaDeath")
function arenaDeath.onDeath(player)
	if player:getStorageValue(arenaStorage.Pit) > 0 then
		player:setStorageValue(arenaStorage.Pit, -1)
		cancelSession(player:getId())
	end
	return true
end
arenaDeath:register()

local arenaLogout = CreatureEvent("SvargrondArenaLogout")
function arenaLogout.onLogout(player)
	cancelSession(player:getId())
	return true
end
arenaLogout:register()

local trophyData = {
	[23201] = { arena = 1, item = 5807, storage = arenaStorage.Trophy[1], description = "It is given to the courageous victor of the barbarian arena in greenhorn difficulty. Awarded to %s." },
	[23202] = { arena = 2, item = 5806, storage = arenaStorage.Trophy[2], description = "It is given to the courageous victor of the barbarian arena in scrapper difficulty. Awarded to %s." },
	[23203] = { arena = 3, item = 5805, storage = arenaStorage.Trophy[3], description = "It is given to the courageous victor of the barbarian arena in warlord difficulty. Awarded to %s." },
}

local arenaTrophy = MoveEvent()
function arenaTrophy.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	local data = trophyData[item:getUniqueId()]
	if not player or not data then
		return true
	end
	if player:getStorageValue(arenaStorage.Arena) <= data.arena then
		return true
	end
	if player:getStorageValue(data.storage) == 1 then
		return true
	end
	local trophyPosition = player:getPosition()
	trophyPosition.y = trophyPosition.y - 1
	local trophy = Game.createItem(data.item, 1, trophyPosition)
	if trophy then
		trophy:setAttribute(ITEM_ATTRIBUTE_DESCRIPTION, string.format(data.description, player:getName()))
		player:setStorageValue(data.storage, 1)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_RED)
	end
	return true
end
arenaTrophy:type("stepin")
arenaTrophy:uid(23201, 23202, 23203)
arenaTrophy:register()

local rewardDefinitions = {
	[4028] = { arena = 1, storage = arenaStorage.Reward[1] },
	[4029] = { arena = 1, storage = arenaStorage.Reward[1] },
	[4030] = { arena = 1, storage = arenaStorage.Reward[1] },
	[4031] = { arena = 1, storage = arenaStorage.Reward[1] },
	[4032] = { arena = 1, storage = arenaStorage.Reward[1] },
	[4033] = { arena = 2, storage = arenaStorage.Reward[2] },
	[4034] = { arena = 2, storage = arenaStorage.Reward[2] },
	[4035] = { arena = 2, storage = arenaStorage.Reward[2] },
	[4036] = { arena = 2, storage = arenaStorage.Reward[2] },
	[4037] = { arena = 2, storage = arenaStorage.Reward[2] },
	[4038] = { arena = 3, storage = arenaStorage.Reward[3] },
	[4039] = { arena = 3, storage = arenaStorage.Reward[3] },
	[4040] = { arena = 3, storage = arenaStorage.Reward[3] },
	[4041] = { arena = 3, storage = arenaStorage.Reward[3] },
	[4042] = { arena = 3, storage = arenaStorage.Reward[3] },
}

local arenaReward = Action()
function arenaReward.onUse(player, item)
	local data = rewardDefinitions[item:getUniqueId()]
	if not data then
		return false
	end
	if player:getStorageValue(arenaStorage.Arena) <= data.arena then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have not completed this arena difficulty yet.")
		return true
	end
	if player:getStorageValue(data.storage) > 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "This arena reward has already been claimed.")
		return true
	end
	local chest = Container(item:getUniqueId())
	if not chest or chest:getSize() == 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "This reward chest is empty. Please report it to an administrator.")
		return true
	end

	local contents = chest:getItems()
	local reward
	if #contents == 1 then
		reward = contents[1]:clone()
	else
		reward = Game.createItem(#contents > 8 and 1988 or 1987, 1)
		for _, content in ipairs(contents) do
			local clone = content:clone()
			if reward:addItemEx(clone) ~= RETURNVALUE_NOERROR then
				clone:remove()
				reward:remove()
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The arena reward could not be prepared. Please report this to an administrator.")
				return true
			end
		end
	end

	if player:addItemEx(reward) ~= RETURNVALUE_NOERROR then
		reward:remove()
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You do not have enough room or capacity to take this reward.")
		return true
	end
	player:setStorageValue(arenaStorage.Pit, -1)
	player:setStorageValue(data.storage, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have claimed one reward from the " .. arenaNames[data.arena] .. " arena.")
	return true
end
for uniqueId = 4028, 4042 do
	arenaReward:uid(uniqueId)
end
arenaReward:register()
