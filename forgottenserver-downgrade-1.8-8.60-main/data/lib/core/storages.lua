--[[
Reserved storage ranges:
- 300000 to 301000+ reserved for achievements
- 20000 to 21000+ reserved for achievement progress
- 10000000 to 20000000 reserved for outfits and mounts on source
- 40000 to 45000+ reserved for house protection system
]] --
PlayerStorageKeys = {
    annihilatorReward = 30015,
    promotion = 30018,
    delayLargeSeaShell = 30019,
    firstRod = 30020,
    -- Existing Crystal NPC storage for Storage.Quest.U8_1.TibiaTales.TheExterminator.
    theExterminator = 595764419,
    -- Existing Crystal NPC questline and the password assigned by Thanita.
    towerDefence = 1298938309,
    towerDefencePassword = 1489055976,
    towerDefenceDoor = 54890,
    -- Classic Killing in the Name Of sign-up flag (legacy JOIN_STOR, verified against the Alkuriuis quest library).
    killingInTheNameOfJoin = 100157,
    -- Classic Tibia Tales: The Ultimate Booze Quest (8.10).
    ultimateBoozeQuest = 100158,
    -- Scatterbrained Sorcerer Quest (8.50): Mission 1, Hat for the Sane.
    scatterbrainedSorcerer = 45215,
    -- Scatterbrained Sorcerer Quest (8.50): Amarie's Mission 3 conversation state.
    scatterbrainedSorcererAmarie = 45216,
    -- Scatterbrained Sorcerer Quest (8.50): Grodrik's Mission 3 conversation state.
    scatterbrainedSorcererGrodrik = 45217,
    -- Scatterbrained Sorcerer Mission 3: per-player common answer and questionnaire masks.
    scatterbrainedSorcererCommonAnswer = 45218,
    scatterbrainedSorcererAmarieQuestions = 45219,
    scatterbrainedSorcererGrodrikQuestions = 45220,
    -- Scatterbrained Sorcerer Mission 4: current book-color question (1-6, 7 ready to report).
    scatterbrainedSorcererBookQuestion = 45221,
    -- Scatterbrained Sorcerer Mission 5: Frodo dialogue trail and Xodet dialogue trail.
    scatterbrainedSorcererFrodoTrail = 45222,
    scatterbrainedSorcererXodetTrail = 45223,
    -- Isle of Evil 8.50: King Tibianus reward claimed once.
    isleOfEvilKingReward = 45110,
    -- Isle of Evil 8.50: staged NPC mission progress.
    isleOfEvilQuestline = 100159,
    -- Isle of Evil 8.50: Scutty's Carrion Worm task, independent of Rapanaio's stages.
    isleOfEvilWorms = 100160,
    -- Isle of Evil 8.50: Scutty's Carrion Worm count and restart fee state.
    isleOfEvilWormCount = 100167,
    isleOfEvilWormPenalty = 100168,
    -- Isle of Evil 8.50: one-time Nautical Map chest reward.
    isleOfEvilNauticalMapChest = 100169,
    -- The Shattered Isles (7.8): Chondur's five separate pirate voodoo doll hand-ins.
    chondurPirateVoodooDolls = 100163,
    -- Raymond Striker's repeat count for the classic pirate task.
    raymondPirateTaskRepeatCount = 100164,
    -- Secret Service AVIN Mission 01: count Gamel's two spawned Bandits.
    avinGamelBanditKills = 100165,
    avinGamelBanditOwner = 100166,
    -- To Appease the Mighty (8.1): remember which treaty fortresses were visited.
    toAppeaseUmarVisited = 100161,
    toAppeaseUbaidVisited = 100162,
    delayWallMirror = 30021,
    madSheepSummon = 30023,
    crateUsable = 30024,
    houseProtectionBase = 40000,
    houseGuestListBase = 41000, 
    achievementsBase = 300000,
    achievementsCounter = 20000,
    ExerciseDummyExhaust = 30029,
    isCasting = 30030,
    isCastingPassword = 30031,
    rewardExercise = 90705,
    guildBroadcastCooldown = 50000,
    guildLeaderChatCooldown = 50001,
    expColor = 50100,
    healthDisplay = 50101,
    emoteSpells = 50102,
    taskBoardBountyKillBoostUntil = 50200,
    taskBoardWeeklyKillBoostUntil = 50201,
    taskBoardWeeklyReducedItemsUntil = 50202,
    dailyRewardLastDay = 90720,
    dailyRewardIndex = 90721,
    dailyRewardStreak = 90722,
    dailyRewardJokerTokens = 90723,
    dailyRewardInstantTokens = 90724,
    dailyRewardJokerMonth = 90725,

    -- Battle Pass
    -- The detailed state is persisted in player KV under the "battlepass" scope.
    -- This numeric storage is reserved for the active reward timer.
    battlePassDoubleSkillUntil = 90731,

    -- Forge system
    forgeDust = 10000,
    forgeDustLimit = 10001,

    -- Influenced creatures
    influencedSpawnTime = 10050,

    -- House Construction
    constructionCooldown = 45001,

    -- The Oracle NPC
    oracleVisits = 90001,
    oracleTrialWisdom = 90002,
    oracleTrialCourage = 90003,
    oracleTrialPatience = 90004,
    oracleRiddleId = 90005,
    oracleRewardGiven = 90006,
}

STORAGE_EXP_COLOR = PlayerStorageKeys.expColor
STORAGE_HEALTH_DISPLAY = PlayerStorageKeys.healthDisplay
STORAGE_EMOTE_SPELLS = PlayerStorageKeys.emoteSpells

GlobalStorageKeys = {
    workbench = 30050,
    workbenchOwner = 30051,
    boostedCreatureIndex = 90001,
    boostedCreatureDay = 90002,
    battlePassSeasonEpoch = 90500,
    battlePassSeasonStartedAt = 90501,
}

AccountStorageKeys = {}

-- Check duplicates player storage keys
do
    local duplicates = {}
    for name, id in pairs(PlayerStorageKeys) do
        if duplicates[id] then error("Duplicate keyStorage: " .. id) end
        duplicates[id] = name
    end

    local __index = function(self, key)
        local keyStorage = rawget(PlayerStorageKeys, key)
        if not keyStorage then debugPrint("Invalid keyStorage: " .. key) end
        return keyStorage
    end

    setmetatable(PlayerStorageKeys, {__index = __index})
end

-- Check duplicates global storage keys
do
    local duplicates = {}
    for name, id in pairs(GlobalStorageKeys) do
        if duplicates[id] then error("Duplicate keyStorage: " .. id) end
        duplicates[id] = name
    end


    local __index = function(self, key)
        local keyStorage = rawget(GlobalStorageKeys, key)
        if not keyStorage then debugPrint("Invalid keyStorage: " .. key) end
        return keyStorage
    end

    setmetatable(GlobalStorageKeys, {__index = __index})
end
