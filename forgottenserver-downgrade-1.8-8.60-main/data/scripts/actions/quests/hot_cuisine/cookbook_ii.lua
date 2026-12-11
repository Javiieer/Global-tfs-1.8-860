local cookbookII = Action()

local recipes = {
	"Coconut Shrimp Bake\n- 5 vials of coconut milk\n- 5 brown mushrooms\n- 5 red mushrooms\n- 10 rice balls\n- 10 shrimps",
	"Blackjack\n- 5 sandcrawler shells\n- 2 vials of water\n- 20 carrots\n- 10 potatoes\n- 3 jalapeno peppers",
	"Demonic Candy Balls\n- 3 candies\n- 3 candy canes\n- 2 bars of chocolate\n- 15 gingerbread men\n- 1 flask of demonic blood",
	"Sweet Mangonaise Elixir\n- 40 eggs\n- 20 mangos\n- 10 honeycombs\n- 1 bottle of bug milk\n- 1 blessed wooden stake",
}

function cookbookII.onUse(player, item)
	player:showTextDialog(item:getId(), table.concat(recipes, "\n\n"))
	return true
end

cookbookII:id(11541)
cookbookII:register()
