local machinePosition = Position(33268, 31830, 10)
local groupLeverPosition = Position(33271, 31835, 10)
local bossPosition = Position(33267, 31836, 12)
local groupExit = Position(33265, 31838, 10)
local rooms = {
	[1] = {
		gem = 676, soil = 941, rare = 946, corpse = { [8136] = true, [8141] = true },
		arrival = Position(33183, 32197, 13), exits = {Position(33180, 32197, 13), Position(33199, 32106, 13)},
		returnTo = Position(33268, 31831, 10), boss = "Fire Overlord",
		altarGround = 7739, crystal = 7743, altar = Position(33199, 32103, 13),
		crystals = {{33198,32102}, {33201,32102}, {33203,32104}, {33203,32107},
			{33201,32109}, {33198,32109}, {33196,32107}, {33196,32104}},
		ready = Position(33268, 31833, 10), groupArrival = Position(33268, 31833, 12),
		charger = Position(33263, 31811, 12),
	},
	[2] = {
		gem = 677, soil = 940, rare = 947, corpse = { [8105] = true, [8106] = true },
		arrival = Position(33331, 32076, 13), exits = {Position(33329, 32074, 13), Position(33348, 32208, 13)},
		returnTo = Position(33268, 31840, 10), boss = "Earth Overlord",
		altarGround = 7748, crystal = 7742, altar = Position(33347, 32208, 13),
		crystals = {{33346,32203}, {33349,32203}, {33351,32205}, {33351,32208},
			{33349,32210}, {33346,32210}, {33344,32208}, {33344,32205}},
		ready = Position(33268, 31838, 10), groupArrival = Position(33267, 31838, 12),
		charger = Position(33263, 31860, 12),
	},
	[3] = {
		gem = 675, soil = 944, rare = 942, corpse = { [8137] = true, [8140] = true },
		arrival = Position(33265, 32202, 13), exits = {Position(33262, 32202, 13), Position(33286, 32101, 13)},
		returnTo = Position(33272, 31835, 10), boss = "Ice Overlord",
		altarGround = 7740, crystal = 7741, altar = Position(33286, 32102, 13),
		crystals = {{33285,32097}, {33288,32097}, {33290,32099}, {33290,32102},
			{33288,32104}, {33285,32104}, {33283,32102}, {33283,32099}},
		ready = Position(33270, 31835, 10), groupArrival = Position(33270, 31835, 12),
		charger = Position(33290, 31838, 12),
	},
	[4] = {
		gem = 678, soil = 945, rare = 948, corpse = { [8138] = true, [8139] = true },
		arrival = Position(33087, 32096, 13), exits = {Position(33085, 32094, 13), Position(33095, 32193, 13)},
		returnTo = Position(33264, 31835, 10), boss = "Energy Overlord",
		altarGround = 7738, crystal = 7737, altar = Position(33095, 32194, 13),
		crystals = {{33094,32189}, {33097,32189}, {33099,32191}, {33099,32194},
			{33097,32196}, {33094,32196}, {33092,32194}, {33092,32191}},
		ready = Position(33266, 31835, 10), groupArrival = Position(33265, 31835, 12),
		charger = Position(33244, 31835, 12),
	},
}

-- On this map these static spawns bypass the offering and cooperation.
local staticBossSpawns = {
	["Fire Overlord"] = Position(33201, 32105, 13),
	["Earth Overlord"] = Position(33348, 32210, 13),
	["Ice Overlord"] = Position(33286, 32103, 13),
	["Energy Overlord"] = Position(33095, 32195, 13),
	["Lord of the Elements"] = Position(33268, 31835, 12),
}
local questSpawn = Event()
function questSpawn.onSpawn(monster, position, startup, artificial)
	return artificial or staticBossSpawns[monster:getName()] ~= position
end
questSpawn:register()

local switches = {
	[9025] = Position(33272, 31831, 12), [9026] = Position(33263, 31831, 12),
	[9027] = Position(33263, 31840, 12), [9028] = Position(33272, 31840, 12),
}
local storage = Storage.Quest.U8_2.ElementalSpheres.QuestLine
local fight
local soilAction = Action()
local gemAction = Action()
local altar = MoveEvent()
altar:type("additem")
local byAltar = {}
local byCrystal = {}
for _, room in ipairs(rooms) do
	room.charged = {}
	soilAction:id(room.soil, room.rare)
	gemAction:id(room.gem)
	altar:position(room.altar)
	byAltar[tostring(room.altar)] = room
	for _, point in ipairs(room.crystals) do
		local position = Position(point[1], point[2], 13)
		byCrystal[tostring(position)] = room
	end
end

local function roomFor(player)
	return rooms[player:getVocation():getBaseId()]
end

local function canEnterSphere(player)
	local stage = player:getStorageValue(storage)
	return player:getLevel() >= 80 and (stage == 1 or stage == 2)
end

local function say(player, message)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, message)
end

local setup = GlobalEvent("EdronElementalSpheres")
function setup.onStartup()
	local tile = Tile(machinePosition)
	local previousPortal = tile and tile:getItemById(1949)
	local oldDestination = Position(33086, 32096, 13)
	if previousPortal and previousPortal:getDestination() == oldDestination then
		if previousPortal:remove() and not Game.createItem(842, 1, machinePosition) then
			local restoredPortal = Game.createItem(1949, 1, machinePosition)
			if restoredPortal then
				restoredPortal:setDestination(oldDestination)
			end
		end
	end
	local leverTile = Tile(groupLeverPosition)
	if leverTile and not leverTile:getItemById(2772) then
		Game.createItem(2772, 1, groupLeverPosition)
	end
	for _, room in ipairs(rooms) do
		for _, exit in ipairs(room.exits) do
			local exitTile = Tile(exit)
			local portal = exitTile and exitTile:getItemById(1949)
			if portal then
				portal:setDestination(room.returnTo)
			end
		end
		local chargerTile = Tile(room.charger)
		if chargerTile and not chargerTile:getItemById(844) and not chargerTile:getItemById(845) then
			Game.createItem(844, 1, room.charger)
		end
	end
	return true
end
setup:register()

function gemAction.onUse(player, gem, fromPosition, target, toPosition)
	if toPosition ~= machinePosition or not target or not target:isItem() or target:getId() ~= 842 then
		return false
	end
	local room = roomFor(player)
	if not canEnterSphere(player) or not room or gem:getId() ~= room.gem then
		say(player, "Arkulius must assign you this mission, and the gems must match your vocation.")
		return true
	end
	local progress = player:questKV("elemental-spheres")
	local count = math.max(0, progress:get("machine-gems") or 0)
	if count == 20 then
		say(player, "The machine is already charged. Use it to enter your sphere.")
		return true
	end
	local amount = math.min(20 - count, gem:getCount())
	if gem:remove(amount) then
		progress:set("machine-gems", count + amount)
		say(player, "The machine holds " .. (count + amount) .. " of your 20 enchanted gems.")
	end
	return true
end
gemAction:register()

local machine = Action()
function machine.onUse(player, item)
	local room = roomFor(player)
	local progress = player:questKV("elemental-spheres")
	if not canEnterSphere(player) or not room or (progress:get("machine-gems") or 0) ~= 20 then
		say(player, "Charge the machine with 20 enchanted gems for your vocation.")
		return true
	end
	if player:teleportTo(room.arrival) then
		progress:set("machine-gems", 0)
		room.arrival:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end
machine:position(machinePosition)
machine:register()

function soilAction.onUse(player, soil, fromPosition, target, toPosition)
	local room = roomFor(player)
	if not room or not target or not target:isItem() then
		return false
	end
	if toPosition == room.charger and soil:getId() == room.rare
		and (target:getId() == 844 or target:getId() == 845) then
		if not fight or not fight.players[player:getGuid()] or player:getStorageValue(storage) ~= 2 then
			return false
		end
		if fight.charged[player:getGuid()] then
			say(player, "You already charged your machine.")
		elseif soil:remove(1) then
			fight.charged[player:getGuid()] = true
			toPosition:sendMagicEffect(CONST_ME_PURPLEENERGY)
			say(player, "You charge the machine with your elemental substance.")
		end
		return true
	end
	if byCrystal[tostring(toPosition)] ~= room or soil:getId() ~= room.soil
		or target:getId() ~= room.crystal
		or not canEnterSphere(player) then
		return false
	end
	local key = tostring(toPosition)
	if (room.charged[key] or 0) > os.time() then
		say(player, "This crystal is already charged.")
	elseif soil:remove(1) then
		room.charged[key] = os.time() + 300
		toPosition:sendMagicEffect(CONST_ME_PURPLEENERGY)
		say(player, "You charge the elemental crystal.")
	end
	return true
end
soilAction:register()

function altar.onAddItem(corpse, tileItem, position)
	local room = byAltar[tostring(position)]
	local tile = Tile(position)
	local ground = tile and tile:getGround()
	if not room or not ground or ground:getId() ~= room.altarGround
		or not room.corpse[corpse:getId()] or (room.live and Monster(room.live)) then
		return true
	end
	for _, point in ipairs(room.crystals) do
		if (room.charged[tostring(Position(point[1], point[2], 13))] or 0) <= os.time() then
			return true
		end
	end
	local overlord = Game.createMonster(room.boss, room.altar, true)
	if overlord then
		room.live = overlord:getId()
		room.charged = {}
		corpse:remove()
		room.altar:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end
altar:register()

local arenaFrom = Position(33238, 31806, 12)
local arenaTo = Position(33297, 31865, 12)
local function clearFight(session)
	if fight ~= session then
		return
	end
	fight = nil
	local monster = session.boss and Monster(session.boss)
	if monster then
		monster:remove()
	end
	for _, player in pairs(Game.getPlayers()) do
		if session.players[player:getGuid()] and player:getPosition():isInRange(arenaFrom, arenaTo) then
			player:teleportTo(groupExit)
		end
	end
	for uid, position in pairs(switches) do
		local tile = Tile(position)
		-- The stand positions are one tile from each mapped lever.
		local offset = uid == 9025 or uid == 9028
		local leverTile = Tile(Position(position.x + (offset and 1 or -1), position.y, position.z))
		local lever = leverTile and leverTile:getItemById(2773)
		if tile and lever and lever:getUniqueId() == uid then
			lever:transform(2772)
		end
	end
end

local groupLever = Action()
function groupLever.onUse(player)
	if fight then
		say(player, "Wait for the current team to leave.")
		return true
	end
	local roster = {}
	for _, room in ipairs(rooms) do
		local tile = Tile(room.ready)
		local creature = tile and tile:getTopCreature()
		local member = creature and creature:getPlayer()
		if not member or roomFor(member) ~= room or member:getLevel() < 80
			or member:getStorageValue(storage) ~= 2 or member:getItemCount(room.rare) == 0 then
			say(player, "You need one eligible player of each of the four vocations.")
			return true
		end
		roster[member:getGuid()] = member
	end
	if not roster[player:getGuid()] then
		return true
	end
	local session = {players = {}, charged = {}, switched = {}, collected = {}}
	fight = session
	for guid, member in pairs(roster) do
		local room = roomFor(member)
		session.players[guid] = true
		if not member:teleportTo(room.groupArrival) then
			clearFight(session)
			return true
		end
	end
	addEvent(function(waiting)
		if fight == waiting and not waiting.boss then
			clearFight(waiting)
		end
	end, 10 * 60 * 1000, session)
	return true
end
groupLever:position(groupLeverPosition)
groupLever:register()

local bossLever = Action()
function bossLever.onUse(player, item)
	if not fight or fight.boss or not fight.players[player:getGuid()] then
		return false
	end
	for guid in pairs(fight.players) do
		if not fight.charged[guid] then
			say(player, "All four machines must be charged first.")
			return true
		end
	end
	local uid = item:getUniqueId()
	if fight.switched[uid] or player:getPosition() ~= switches[uid] then
		return true
	end
	for _, guid in pairs(fight.switched) do
		if guid == player:getGuid() then
			say(player, "Each player can operate only one switch.")
			return true
		end
	end
	fight.switched[uid] = player:getGuid()
	item:transform(2773)
	local ready = true
	for leverUid, stand in pairs(switches) do
		local guid = fight.switched[leverUid]
		local tile = Tile(stand)
		local creature = tile and tile:getTopCreature()
		local member = creature and creature:getPlayer()
		if not guid or not member or member:getGuid() ~= guid then
			ready = false
			if guid then
				fight.switched[leverUid] = nil
				local east = leverUid == 9025 or leverUid == 9028
				local leverTile = Tile(Position(stand.x + (east and 1 or -1), stand.y, stand.z))
				local pulled = leverTile and leverTile:getItemById(2773)
				if pulled and pulled:getUniqueId() == leverUid then
					pulled:transform(2772)
				end
			end
		end
	end
	if not ready then
		return true
	end
	local boss = Game.createMonster("Lord of the Elements", bossPosition, true)
	if boss then
		fight.boss = boss:getId()
		addEvent(clearFight, 10 * 60 * 1000, fight)
		for _, member in pairs(Game.getPlayers()) do
			if fight.players[member:getGuid()] then
				say(member, "The Lord of the Elements has arrived.")
			end
		end
	else
		clearFight(fight)
	end
	return true
end
for uid in pairs(switches) do
	bossLever:uid(uid)
end
bossLever:register()

function TibiaTales.collectNeutralMatter(player, corpse, position)
	if not corpse or not corpse:isItem() or corpse:getId() ~= 8181
		or not position:isInRange(arenaFrom, arenaTo) then
		return false
	end
	local guid = player:getGuid()
	if not fight or not fight.boss or Monster(fight.boss) or not fight.players[guid]
		or fight.collected[guid] or player:getStorageValue(storage) ~= 2 then
		return true
	end
	if player:addItem(954, 1, false) then
		fight.collected[guid] = true
		say(player, "You extract some neutral matter.")
	end
	return true
end
