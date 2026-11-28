local eggId, shellId = 233, 180
local spiderEggs = {
	{position = Position(33178, 31862, 12), spawn = Position(33178, 31865, 12)},
	{position = Position(33188, 31868, 12), spawn = Position(33184, 31868, 12)},
	{position = Position(33178, 31873, 12), spawn = Position(33178, 31870, 12)},
	{position = Position(33173, 31869, 12), spawn = Position(33176, 31869, 12)},
}

local function restoreSpiderEgg(position)
	local tile = Tile(position)
	local shell = tile and tile:getItemById(shellId)
	if shell then
		shell:transform(eggId)
	end
end

local spiderSetup = GlobalEvent("EdronSpiderCultEggs")
function spiderSetup.onStartup()
	-- The western alcove still has its original web and chest but lacks an egg.
	local position = spiderEggs[4].position
	local tile = Tile(position)
	local webTile = Tile(Position(33174, 31869, 12))
	local chest = tile and tile:getItemById(2472)
	if chest and chest:getUniqueId() == 1349 and webTile and webTile:getItemById(183) and not tile:getItemById(eggId) then
		Game.createItem(eggId, 1, position)
	end
	return true
end
spiderSetup:register()

function TibiaTales.useEdronSpiderEgg(player, egg)
	for index, entry in ipairs(spiderEggs) do
		if egg:getPosition() == entry.position then
			local storage = Storage.Quest.U8_1.TibiaTales.AgainstTheSpiderCult
			local stage = player:getStorageValue(storage)
			if player:getLevel() < 42 or stage < 1 or stage >= 5 then
				player:sendCancelMessage("You need Daniel Steelsoul's mission to destroy this egg.")
				return true
			end
			local progress = player:questKV("against-the-spider-cult"):scoped("eggs")
			local key = tostring(index)
			if progress:get(key) then
				player:sendCancelMessage("You have already destroyed this egg.")
				return true
			end
			if not Game.createMonster("Giant Spider", entry.spawn, true) then
				player:sendCancelMessage("There is no room for the spider to emerge.")
				return true
			end
			egg:transform(shellId)
			progress:set(key, true)
			player:setStorageValue(storage, stage + 1)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have destroyed a spider egg.")
			addEvent(restoreSpiderEgg, 30000, entry.position)
			return true
		end
	end
	return false
end

local graveyard = {
	[4008] = Position(33188, 31688, 6), [4009] = Position(33190, 31691, 6),
	[4010] = Position(33210, 31670, 7), [4011] = Position(33219, 31671, 7),
	[4012] = Position(33215, 31667, 7), [4013] = Position(33223, 31665, 7),
	[4014] = Position(33217, 31661, 7), [4015] = Position(33203, 31677, 6),
	[4016] = Position(33205, 31680, 6), [4017] = Position(33203, 31682, 6),
	[4018] = Position(33203, 31687, 6), [4019] = Position(33204, 31688, 6),
	[4020] = Position(33202, 31689, 6), [4021] = Position(33197, 31687, 6),
	[4022] = Position(33196, 31691, 6), [4023] = Position(33192, 31688, 6),
}

local holyWater = Action()
function holyWater.onUse(player, vial, fromPosition, target, toPosition)
	if not target or not target:isItem() or target:getId() ~= 1979 then
		return false
	end
	local aid = target:getActionId()
	if graveyard[aid] ~= toPosition then
		return false
	end
	local storage = Storage.Quest.U8_1.RestInHallowedGround
	if player:getStorageValue(storage.Questline) ~= 3 then
		player:sendCancelMessage("Amanda must ask you to bless the graves first.")
		return true
	end
	local progress = player:questKV("rest-in-hallowed-ground"):scoped("graves")
	local key = tostring(aid)
	if progress:get(key) then
		player:sendCancelMessage("You have already blessed this grave.")
		return true
	end
	local total = math.max(0, player:getStorageValue(storage.HolyWater)) + 1
	progress:set(key, true)
	player:setStorageValue(storage.HolyWater, total)
	toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	if total >= 15 then
		vial:transform(2874, 0)
		player:setStorageValue(storage.Questline, 4)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The last grave is blessed. Return to Amanda.")
	else
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You bless the grave.")
	end
	return true
end
holyWater:id(133)
holyWater:register()
