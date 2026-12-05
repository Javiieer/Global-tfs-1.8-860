local mType = Game.createMonsterType("Kitty")
local monster = {}

monster.name = "Kitty"
monster.description = "Queen Eloise's cat"
monster.experience = 40
monster.outfit = {
    lookType = 125,
}

monster.health = 75
monster.maxHealth = 75
monster.race = "blood"
monster.corpse = 6051
monster.speed = 200
monster.manaCost = 420

monster.changeTarget = {
    interval = 4000,
    chance = 0,
}

monster.strategiesTarget = {
    nearest = 100,
}

monster.flags = {
    summonable = false,
    attackable = false,
    hostile = true,
    convinceable = true,
    pushable = false,
    rewardBoss = false,
    illusionable = true,
    canPushItems = true,
    canPushCreatures = true,
    staticAttackChance = 70,
    targetDistance = 1,
    runHealth = 0,
    healthHidden = false,
    isBlockable = false,
    canWalkOnEnergy = false,
    canWalkOnFire = false,
    canWalkOnPoison = false,
}

monster.attacks = {
    { name = "melee", interval = 2000, chance = 100, minDamage = 0, maxDamage = -40 },
}

monster.defenses = {
    defense = 15,
    armor = 15,
    mitigation = 0,
    { name = "speed", interval = 2000, chance = 15, speedChange = 200, duration = 5000, effect = CONST_ME_MAGIC_RED },
}

monster.elements = {
    { type = COMBAT_DEATHDAMAGE, percent = -10 },
    { type = COMBAT_ICEDAMAGE, percent = -1 },
}

monster.loot = {
    { name = "meat", chance = 35190, maxCount = 4 },
    { name = "striped fur", chance = 10830 },
}

mType:register(monster)
