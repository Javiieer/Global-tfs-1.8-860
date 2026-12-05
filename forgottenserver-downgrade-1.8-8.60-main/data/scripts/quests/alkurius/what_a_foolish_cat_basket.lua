local queenCatRoomEffects = {
    Position(32312, 31745, 9),
    Position(32313, 31745, 9),
    Position(32314, 31746, 9),
    Position(32315, 31746, 9),
    Position(32316, 31746, 9),
    Position(32317, 31745, 9),
}

local function removeKitty(monsterId)
    local kitty = Monster(monsterId)
    if kitty then
        kitty:remove()
    end
end

local catBasket = Action()
function catBasket.onUse(player, item)
    if player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.Questline) ~= 19
        or player:getStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CatBasket) == 1 then
        return false
    end

    local basketPosition = item:getPosition()
    local toyMouse = Game.createItem(123, 1, basketPosition)
    if not toyMouse then
        player:sendCancelMessage("The cat basket could not be searched right now.")
        return true
    end

    player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.CatBasket, 1)
    player:say("The queen's cat is not amused!", TALKTYPE_MONSTER_SAY)
    player:getPosition():sendMagicEffect(CONST_ME_DRAWBLOOD)
    player:say("Fchhhhh", TALKTYPE_MONSTER_SAY, false, player, queenCatRoomEffects[1])
    for _, effectPosition in ipairs(queenCatRoomEffects) do
        effectPosition:sendMagicEffect(CONST_ME_POFF)
    end

    basketPosition:sendMagicEffect(CONST_ME_POFF)
    local kitty = Game.createMonster("Kitty", Position(basketPosition.x, basketPosition.y + 1, basketPosition.z))
    if kitty then
        addEvent(removeKitty, 10000, kitty:getId())
    end
    return true
end
catBasket:id(122) -- Mateuz Cat Basket; Alkuriuis legacy server ID 7486.
catBasket:register()
