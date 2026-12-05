local flaskTransforms = {
    [2127] = {
        result = 107,
        message = "This mission stinks ... and now you do as well!",
        poisonOutfit = true,
    },
    [6065] = {
        result = 126,
        message = "You carefully gather the quara ink.",
    },
    [111] = {
        result = 125,
        message = "You carefully gather the stalker blood.",
    },
}

local poisonOutfit = Condition(CONDITION_OUTFIT)
poisonOutfit:setTicks(8000)
poisonOutfit:setOutfit({ lookTypeEx = 1496 })

local flask = Action()
function flask.onUse(player, item, fromPosition, target)
    local transform = target and flaskTransforms[target:getId()]
    if not transform then
        return false
    end

    if transform.poisonOutfit then
        player:addCondition(poisonOutfit)
    end
    player:say(transform.message, TALKTYPE_MONSTER_SAY)
    player:getPosition():sendMagicEffect(CONST_ME_HITBYPOISON)
    item:transform(transform.result)
    return true
end
flask:id(110) -- Mateuz empty special flask; Alkuriuis legacy item 7478.
flask:register()
