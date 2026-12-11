-- Classic Inquisition passage controls from the 8.60 reference datapack.
-- The source used server IDs; this ClientID map and Mateuz items.otb use
-- ClientIDs. Keep these pairs explicit to avoid copying source IDs directly.
local passages = {
	{
		closedId = 2162, -- Source server ID 1524 -> ClientID 2162.
		openId = 1295, -- Source server ID 1050 -> ClientID 1295.
		positions = {
			Position(33226, 31721, 11), Position(33227, 31721, 11), Position(33228, 31721, 11),
			Position(33229, 31721, 11), Position(33230, 31721, 11), Position(33231, 31721, 11),
			Position(33232, 31721, 11), Position(33233, 31721, 11), Position(33234, 31721, 11),
			Position(33235, 31721, 11), Position(33236, 31721, 11), Position(33237, 31721, 11),
			Position(33238, 31721, 11),
		},
	},
	{
		closedId = 2164, -- Source server ID 1526 -> ClientID 2164.
		openId = 1294, -- Source server ID 1049 -> ClientID 1294.
		positions = {
			Position(33223, 31724, 11), Position(33223, 31725, 11), Position(33223, 31726, 11),
			Position(33223, 31727, 11), Position(33223, 31728, 11), Position(33223, 31729, 11),
			Position(33223, 31730, 11), Position(33223, 31731, 11), Position(33223, 31732, 11),
		},
	},
	{
		closedId = 2162,
		openId = 1295,
		positions = {
			Position(33226, 31735, 11), Position(33227, 31735, 11), Position(33228, 31735, 11),
			Position(33229, 31735, 11), Position(33230, 31735, 11), Position(33231, 31735, 11),
			Position(33232, 31735, 11), Position(33233, 31735, 11), Position(33234, 31735, 11),
			Position(33235, 31735, 11), Position(33236, 31735, 11), Position(33237, 31735, 11),
			Position(33238, 31735, 11),
		},
	},
	{
		closedId = 2164,
		openId = 1294,
		positions = {
			Position(33241, 31724, 11), Position(33241, 31725, 11), Position(33241, 31726, 11),
			Position(33241, 31727, 11), Position(33241, 31728, 11), Position(33241, 31729, 11),
			Position(33241, 31730, 11), Position(33241, 31731, 11), Position(33241, 31732, 11),
		},
	},
}

local function togglePassage(player, item, passage)
	local opening = item:getId() == 2772
	if not opening and item:getId() ~= 2773 then
		return false
	end

	local fromId = opening and passage.closedId or passage.openId
	local toId = opening and passage.openId or passage.closedId
	for _, position in ipairs(passage.positions) do
		local tile = Tile(position)
		local wall = tile and tile:getItemById(fromId)
		if wall then
			wall:transform(toId)
		end
	end

	item:transform(opening and 2773 or 2772)
	return true
end

local lever9017 = Action()
function lever9017.onUse(player, item)
	return togglePassage(player, item, passages[1])
end
lever9017:uid(9017)
lever9017:register()

local lever9018 = Action()
function lever9018.onUse(player, item)
	return togglePassage(player, item, passages[2])
end
lever9018:uid(9018)
lever9018:register()

local lever9019 = Action()
function lever9019.onUse(player, item)
	return togglePassage(player, item, passages[3])
end
lever9019:uid(9019)
lever9019:register()

local lever9020 = Action()
function lever9020.onUse(player, item)
	return togglePassage(player, item, passages[4])
end
lever9020:uid(9020)
lever9020:register()
