local gems = {
    [3029] = {result = 675, first = 150, last = 153, vocation = 2}, -- ice
    [3030] = {result = 676, first = 146, last = 149, vocation = 1}, -- fire
    [3032] = {result = 677, first = 158, last = 161, vocation = 2}, -- earth
    [3033] = {result = 678, first = 154, last = 157, vocation = 1}, -- energy
}

local action = Action()
function action.onUse(player, gem, _, target)
    local recipe = gems[gem:getId()]
    if not target or not target:isItem() then return false end
    local altarId = target:getId()
    if altarId < recipe.first or altarId > recipe.last then return false end

    if player:getLevel() < 30 or not player:isPremium()
        or player:getVocation():getBase():getId() ~= recipe.vocation then
        player:sendCancelMessage("You cannot enchant this gem.")
        return true
    end

    local count = gem:getCount()
    local mana, soul = count * 300, count * 2
    if player:getMana() < mana then
        player:sendCancelMessage(RETURNVALUE_NOTENOUGHMANA)
        return true
    end
    if player:getSoul() < soul then
        player:sendCancelMessage(RETURNVALUE_NOTENOUGHSOUL)
        return true
    end
    if not gem:transform(recipe.result, count) then return false end

    player:addMana(-mana)
    player:addManaSpent(mana)
    player:addSoul(-soul)
    target:getPosition():sendMagicEffect(CONST_ME_HOLYDAMAGE)
    return true
end
for id in pairs(gems) do action:id(id) end
action:register()
