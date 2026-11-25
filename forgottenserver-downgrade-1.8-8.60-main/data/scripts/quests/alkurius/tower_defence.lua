local progressKey = PlayerStorageKeys.towerDefence
local gateActionId = PlayerStorageKeys.towerDefenceDoor
local sealedDoor = { position = Position(32600, 31758, 9), closed = 6258, open = 6259 }
local leaderDoor = { position = Position(32605, 31754, 9), closed = 6252, open = 6253 }
local leaderSpawn = Position(32604, 31753, 9)
local strawMat = {
	{ position = Position(32606, 31756, 9), id = 764 },
	{ position = Position(32606, 31757, 9), id = 765 },
}

local function closeDoor(door)
	local tile = Tile(door.position)
	local item = tile and tile:getItemById(door.open)
	if not item then return end
	if tile:getCreatureCount() > 0 then
		addEvent(closeDoor, 1000, door)
		return
	end
	item:transform(door.closed)
end

local function openDoor(door)
	local tile = Tile(door.position)
	local item = tile and tile:getItemById(door.closed)
	if item then
		item:transform(door.open)
		addEvent(closeDoor, 30000, door)
	end
end

local setup = GlobalEvent("Set up the Tower Defence room")
function setup.onStartup()
	for _, door in ipairs({ sealedDoor, leaderDoor }) do
		local tile = Tile(door.position)
		local item = tile and tile:getItemById(door.closed)
		if item and item:getActionId() == 0 then item:setActionId(gateActionId) end
	end
	for _, part in ipairs(strawMat) do
		local tile = Tile(part.position)
		local ground = tile and tile:getGround()
		if ground and ground:getId() == 429 and not tile:getItemById(part.id) then
			Game.createItem(part.id, 1, part.position)
		end
	end
	return true
end
setup:register()

local gate = Action()
function gate.onUse(player, item)
	local position = item:getPosition()
	local from = player:getPosition()
	if position == sealedDoor.position then
		if player:getStorageValue(progressKey, 0) >= 2 then
			-- The standard 6259 step-in handler reads the door's AID as a storage key.
			player:setStorageValue(gateActionId, 1)
			openDoor(sealedDoor)
		else
			player:sendCancelMessage("The door seems to be sealed against unwanted intruders.")
		end
		return true
	elseif position == leaderDoor.position then
		if from.y < position.y then
			openDoor(leaderDoor)
		elseif item:getId() == leaderDoor.closed then
			player:sendCancelMessage("It is locked.")
		end
		return true
	end
	return false
end
gate:aid(gateActionId)
gate:register()

function TibiaTales.burnTowerDefenceBed(player, target, position)
	for _, part in ipairs(strawMat) do
		if position == part.position and target and target:isItem() and target:getId() == part.id then
			if player:getStorageValue(progressKey, 0) ~= 2 then
				player:sendCancelMessage(RETURNVALUE_NOTPOSSIBLE)
				return true
			end
			openDoor(leaderDoor)
			position:sendMagicEffect(CONST_ME_FIREAREA, player:getInstanceId())
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The straw catches fire and the Goblin Leader's door opens.")
			return true
		end
	end
	return false
end

local leaderDeath = CreatureEvent("TowerDefenceGoblinLeader")
function leaderDeath.onDeath(creature, corpse, killer, mostDamageKiller)
	if creature:getMaster() or creature:getSpawnPosition() ~= leaderSpawn then
		return true
	end

	local winner = mostDamageKiller and (mostDamageKiller:getPlayer() or mostDamageKiller:getMaster())
	if winner and winner:isPlayer() and winner:getStorageValue(progressKey, 0) == 2 then
		winner:setStorageValue(progressKey, 3)
	end
	return true
end
leaderDeath:register()
