-- Wrath of the Emperor, Mission 01: activate the four timed distractions.
local lights = Action()
local globalStorage = GlobalStorage.WrathOfTheEmperor

local function transformAt(position, fromId, toId)
	local tile = Tile(position)
	local lamp = tile and tile:getItemById(fromId)
	if lamp then
		lamp:transform(toId)
	end
end

local function resetLight(storageKey)
	Game.setStorageValue(storageKey, 0)
end

local function restoreLamps(position, fromId, toId)
	transformAt(position, fromId, toId)
end

function lights.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	local uid = item:getUniqueId()
	if uid == 3171 then
		if Game.getStorageValue(globalStorage.Light01) ~= 1 then
			Game.setStorageValue(globalStorage.Light01, 1)
			addEvent(resetLight, 60 * 1000, globalStorage.Light01)
			for _, position in ipairs({ Position(33369, 31075, 8), Position(33372, 31075, 8) }) do
				transformAt(position, 10491, 10490)
				addEvent(restoreLamps, 60 * 1000, position, 10490, 10491)
			end
		end
	elseif uid == 3172 then
		if Game.getStorageValue(globalStorage.Light02) ~= 1 then
			Game.setStorageValue(globalStorage.Light02, 1)
			addEvent(resetLight, 60 * 1000, globalStorage.Light02)
			local position = Position(33360, 31079, 8)
			transformAt(position, 10493, 10507)
			addEvent(restoreLamps, 60 * 1000, position, 10507, 10493)
		end
	elseif uid == 3173 then
		if Game.getStorageValue(globalStorage.Light03) ~= 1 then
			Game.setStorageValue(globalStorage.Light03, 1)
			addEvent(resetLight, 60 * 1000, globalStorage.Light03)
			local position = Position(33346, 31074, 8)
			transformAt(position, 10493, 10507)
			addEvent(restoreLamps, 60 * 1000, position, 10507, 10493)
		end
	elseif uid == 3174 then
		if Game.getStorageValue(globalStorage.Light04) ~= 1 then
			Game.setStorageValue(globalStorage.Light04, 1)
			addEvent(resetLight, 60 * 1000, globalStorage.Light04)
			for y = 31068, 31071 do
				local position = Position(33355, y, 9)
				local tile = Tile(position)
				local wall = tile and tile:getItemById(8348)
				if wall then
					wall:remove()
					addEvent(Game.createItem, 60 * 1000, 8348, 1, position)
				end
			end
		end
	end
	return true
end

lights:uid(3171, 3172, 3173, 3174)
lights:register()
