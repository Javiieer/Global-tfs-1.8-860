local cookbookI = Action()

local recipes = {
	"Rotworm Stew\n- 2 pieces of meat\n- 2 vials of beer\n- 20 potatoes\n- 1 onion\n- 1 bulb of garlic\n- 5 ounces of flour",
	"Hydra Tongue Salad\n- 2 hydra tongues\n- 2 tomatoes\n- 1 cucumber\n- 2 eggs\n- 1 troll green\n- 1 vial of wine",
	"Roasted Dragon Wings\n- 1 fresh dead bat\n- 3 jalapeno peppers\n- 5 brown breads\n- 2 eggs\n- 1 powder herb\n- 5 red mushrooms",
	"Tropical Fried Terrorbird\n- 1 fresh dead chicken\n- 2 lemons\n- 2 oranges\n- 2 mangos\n- 2 vials of coconut milk\n- 1 stone herb",
	"Banana Chocolate Shake\n- 1 bar of chocolate\n- 1 cream cake\n- 2 bananas\n- 2 vials of milk\n- 1 sling herb\n- 1 star herb",
	"Veggie Casserole\n- 2 carrots\n- 2 tomatoes\n- 2 corncobs\n- 2 cucumbers\n- 1 onion\n- 1 bulb of garlic\n- 1 cheese\n- 20 white mushrooms\n- 5 brown mushrooms",
	"Filled Jalapeno Peppers\n- 10 jalapeno peppers\n- 2 cheeses\n- 1 troll green\n- 1 shadow herb\n- 1 vial of mead\n- 2 eggs",
	"Blessed Steak\n- 1 piece of ham\n- 5 plums\n- 1 onion\n- 2 beetroots\n- 1 pumpkin\n- 2 jalapeno peppers",
	"Northern Fishburger\n- 1 northern pike\n- 1 rainbow trout\n- 1 green perch\n- 5 shrimps\n- 2 rolls\n- 1 fern",
	"Carrot Cake\n- 5 carrots\n- 1 vial of milk\n- 1 lemon\n- 10 ounces of flour\n- 2 eggs\n- 10 cookies\n- 2 peanuts",
}

function cookbookI.onUse(player, item)
	player:showTextDialog(item:getId(), table.concat(recipes, "\n\n"))
	return true
end

cookbookI:id(9093)
cookbookI:register()
