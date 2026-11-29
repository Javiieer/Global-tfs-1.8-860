local twinkillerLetter = [[Gelunidas,

The Twinkiller rune is overdue. Send it so I can test it before placing another order. Tell the council I am still alive. If I have to come to Demona myself, I will bring company.

Ferumbras]]

local krendorakPosition = Position(32778, 32282, 11)
local krendorakUid = 9202
local krendorakCorpse = 4024
local krendorakFire = 2123

local function prepareKrendorakBag(bag)
    for _, item in ipairs(bag:getItems()) do
        local id = item:getId()
        if (id == 3053 or id == 3083) and not item:remove() then
            return false
        end
    end

    for _, id in ipairs({3351, 3509}) do
        if bag:getItemCountById(id) == 0 and not bag:addItem(id, 1) then
            return false
        end
    end
    return true
end

local fire = GlobalEvent("KrendorakCorpseFire")
function fire.onStartup()
    local tile = Tile(krendorakPosition)
    local corpse = tile and tile:getItemById(krendorakCorpse)
    if corpse and corpse:getUniqueId() == krendorakUid and not tile:getItemByType(ITEM_TYPE_MAGICFIELD) then
        Game.createItem(krendorakFire, 1, krendorakPosition)
    end
    return true
end
fire:register()

local function verifyOutlawBag(bag)
    return bag:isContainer() and bag:getSize() == 2
        and bag:getItemCountById(3295) == 1 and bag:getItemCountById(3039) == 1
end

local chests = {
    [50042] = {quest = "edron-shaman-treasure", item = 2853, bundle = {[3147] = 3},
        position = Position(33127, 31885, 9)},
    [9141] = {quest = "edron-poison-daggers", item = 2854, bundle = {[3299] = 2, [3448] = 30},
        position = Position(33155, 31880, 11)},
    [50041] = {quest = "edron-berserker-treasure", item = 2853, bundle = {[3026] = 3, [3031] = 175},
        position = Position(33199, 31923, 11)},
    [9147] = {quest = "edron-barbarian-axe", item = 3317, position = Position(33184, 31945, 11)},
    [9146] = {quest = "edron-barbarian-axe", item = 3307, position = Position(33185, 31945, 11)},
    [32177] = {quest = "edron-strong-potions", item = 2857, bundle = {[237] = 5},
        position = Position(33163, 31603, 15)},
    [9139] = {quest = "edron-fire-axe", item = 3320, position = Position(33084, 31651, 12)},
    [9218] = {quest = "edron-fire-axe", item = 2853, bundle = {[3098] = 1, [3085] = 1, [3028] = 7},
        position = Position(33078, 31657, 11)},
    [50030] = {quest = "edron-vampire-shield", item = 2853, bundle = {[3058] = 1, [3027] = 1, [3078] = 1},
        position = Position(33188, 31682, 14)},
    [2209] = {quest = "edron-vampire-shield", item = 3302, minLevel = 70, position = Position(33189, 31688, 14)},
    [2210] = {quest = "edron-vampire-shield", item = 3434, minLevel = 70, position = Position(33195, 31688, 14)},
    [9220] = {quest = "edron-troll-cave", item = 3083, position = Position(33143, 31719, 10)},
    [9219] = {quest = "edron-troll-cave", item = 3372, position = Position(33143, 31721, 10)},
    [23124] = {quest = "edron-adorned-uh", item = 11603, position = Position(33136, 31601, 15)},
    [9161] = {quest = "edron-double-hero", item = 3039, position = Position(33109, 31679, 13)},
    [9160] = {quest = "edron-double-hero", item = 3093, position = Position(33110, 31679, 13)},
    [9137] = {quest = "edron-ring", item = 3053, position = Position(33131, 31624, 15)},
    [9138] = {quest = "edron-ring", item = 3091, position = Position(33134, 31624, 15)},
    [9227] = {quest = "edron-wedding-ring", item = 3085, position = Position(33158, 31621, 15)},
    [9164] = {quest = "edron-wedding-ring", item = 3004, position = Position(33158, 31622, 15)},
    [50126] = {quest = "edron-dark-armor", item = 3383, emptyCorpse = 4311,
        position = Position(33178, 31870, 12)},
    [9215] = {quest = "edron-goblin", item = 3409, position = Position(33095, 31801, 10)},
    [9216] = {quest = "edron-goblin", item = 3054, position = Position(33095, 31800, 10)},
    [9134] = {quest = "outlaw-camp", item = 2853, prepare = verifyOutlawBag, minLevel = 45,
        position = Position(32620, 32198, 10)},
    [3314] = {quest = "outlaw-camp", item = 2972, itemAction = 3304, position = Position(32623, 32187, 9)},
    [1296] = {quest = "behemoth", item = 3360, position = Position(33298, 31658, 13)},
    [1297] = {quest = "behemoth", item = 3420, position = Position(33297, 31658, 13)},
    [1298] = {quest = "behemoth", item = 2853, position = Position(33294, 31658, 13)},
    [1299] = {quest = "behemoth", item = 3315, position = Position(33295, 31658, 13)},
    [2212] = {quest = "demon-helmet", item = 3420, position = Position(33313, 31576, 15)},
    [2213] = {quest = "demon-helmet", item = 3387, position = Position(33313, 31575, 15)},
    [2214] = {quest = "demon-helmet", item = 3554, position = Position(33313, 31574, 15)},
    [9131] = {quest = "griffin-shield", item = 3433, minLevel = 30, position = Position(32498, 31721, 15)},
    [9132] = {quest = "griffin-shield", item = 3313, minLevel = 30, position = Position(32500, 31721, 15)},
    [9133] = {quest = "griffin-shield", item = 3323, minLevel = 30, position = Position(32503, 31724, 15)},
    [9143] = {
        quest = "crystal-wand", item = 11609, minLevel = 60, position = Position(32481, 31611, 15),
        letter = twinkillerLetter,
    },
    [9144] = {quest = "crystal-wand", item = 3068, minLevel = 60, position = Position(32479, 31611, 15)},
    [9183] = {quest = "skull-of-ratha", item = 2853, position = Position(32847, 31917, 6)},
    [9184] = {quest = "skull-of-ratha", item = 2853, position = Position(32845, 31917, 6)},
    [14298] = {quest = "skull-of-ratha", item = 2853, position = Position(32867, 31909, 8)},
    [9188] = {quest = "purple-tome", item = 2822, minLevel = 60, position = Position(32424, 31591, 15)},
    [9200] = {quest = "purple-tome", item = 2848, minLevel = 60, position = Position(32421, 31594, 15)},
    [9201] = {quest = "purple-tome", item = 2823, minLevel = 60, position = Position(32427, 31591, 15)},
    [64132] = {quest = "demona-ring", item = 3051, minLevel = 60, position = Position(32515, 31596, 14)},
    [64137] = {quest = "demona-ring", item = 3049, minLevel = 60, position = Position(32504, 31596, 14)},
    [krendorakUid] = {
        quest = "ornamented-shield", item = 2853, position = krendorakPosition,
        prepare = prepareKrendorakBag,
    },
    [9221] = {quest = "giant-smithhammer", item = 3031, position = Position(32778, 32253, 8)},
    [9222] = {quest = "giant-smithhammer", item = 3208, position = Position(32776, 32253, 8)},
    [9223] = {quest = "giant-smithhammer", item = 3034, position = Position(32774, 32253, 8)},
    [9178] = {quest = "power-bolts", item = 2853, position = Position(32816, 32279, 8)},
    [9179] = {quest = "power-bolts", item = 2821, position = Position(32814, 32281, 8)},
    [19912] = {quest = "panpipe", item = 2853, position = Position(32644, 32131, 8)},
    [9180] = {quest = "iron-helmet", item = 2854, position = Position(32769, 32225, 7)},
    [9158] = {quest = "desert-dungeon", item = 3035, position = Position(32668, 32069, 8)},
    [9159] = {quest = "desert-dungeon", item = 2857, position = Position(32675, 32069, 8)},
    [64114] = {quest = "bear-room", item = 3358, position = Position(32141, 32097, 11)},
    [64115] = {quest = "bear-room", item = 3354, position = Position(32144, 32096, 11)},
    [64116] = {quest = "bear-room", item = 2853, position = Position(32146, 32097, 11)},
    [64117] = {quest = "present", item = 2854, position = Position(32149, 32105, 11)},
    [64118] = {quest = "captain-iglues-treasure", item = 2853, position = Position(32039, 32121, 13)},
    [64119] = {quest = "combat-knife", item = 3292, position = Position(32102, 32235, 8)},
    [64120] = {quest = "rapier", item = 3272, position = Position(32099, 32198, 9)},
    [64122] = {quest = "dragon-corpse", item = 2853, position = Position(32179, 32224, 9)},
    [64123] = {quest = "goblin-temple", item = 2853, position = Position(31973, 32209, 12)},
    [64124] = {quest = "goblin-temple", item = 2853, milkVial = true, position = Position(31977, 32209, 12)},
    [64125] = {quest = "minotaur-hell", item = 3283, position = Position(32124, 32064, 12)},
    [64126] = {quest = "minotaur-hell", item = 2853, position = Position(32127, 32065, 12)},
    [64127] = {quest = "minotaur-hell", item = 3483, position = Position(32130, 32066, 12)},
    [64130] = {quest = "short-sword", item = 2821, position = Position(32171, 32197, 7)},
    [64131] = {quest = "studded-legs", item = 2984, position = Position(32005, 32139, 3)},
    [64100] = {quest = "rookgaard-torch", item = 2920, position = Position(32092, 32162, 8)},
    [64135] = {quest = "student-book", item = 7879, position = Position(32097, 32187, 8)},
    [64113] = {quest = "bear-room", item = 2970, itemAction = 4601, position = Position(32150, 32112, 12)},
    [64110] = {quest = "katana", item = 2969, itemAction = 4603, position = Position(32176, 32132, 9)},
    [64111] = {quest = "katana", item = 3300, position = Position(32174, 32149, 11)},
    [64112] = {quest = "katana", item = 3367, position = Position(32175, 32145, 11)},
    [9197] = {quest = "triangle-tower", contents = {3083, 3029, 3097}, stackCounts = {[3029] = 2}, position = Position(32565, 32119, 3)},
    [9211] = {quest = "alawar-vault", item = 2853, position = Position(32201, 31571, 10)},
    [9214] = {quest = "alawar-vault", item = 2970, itemAction = 4503, position = Position(32030, 31688, 8)},
    [9230] = {quest = "alawar-vault", item = 2970, itemAction = 4501, position = Position(32172, 31602, 10)},
    [21996] = {quest = "longsword", item = 3285, position = Position(32649, 31969, 9)},
    [21997] = {quest = "longsword", item = 3004, position = Position(32650, 31969, 9)},
    [21998] = {quest = "longsword", item = 2853, missingMapItem = 3463, position = Position(32651, 31969, 9)},
    [50035] = {quest = "orc-fortress", item = 3318, minLevel = 40, position = Position(32980, 31727, 9)},
    [50036] = {quest = "orc-fortress", item = 3370, minLevel = 40, position = Position(32981, 31727, 9)},
    [50037] = {quest = "orc-fortress", item = 3280, minLevel = 40, position = Position(32985, 31727, 9)},
    [50048] = {quest = "orc-shaman", item = 2853, position = Position(33089, 32030, 9)},
    [50060] = {quest = "time-ring", item = 3076, position = Position(33038, 32171, 9)},
    [50061] = {quest = "time-ring", item = 3053, position = Position(33039, 32171, 9)},
    [50062] = {quest = "time-ring", item = 3082, position = Position(33040, 32171, 9)},
    [50067] = {quest = "heaven-blossom", item = 5921, position = Position(33104, 32154, 8)},
    [50072] = {quest = "dragon-tower", item = 2854, position = Position(33072, 32169, 2)},
    [50073] = {quest = "dragon-tower", item = 2854, position = Position(33078, 32169, 2)},
    [50077] = {quest = "isle-of-the-mists", item = 3032, position = Position(32852, 32332, 7)},
    [50031] = {quest = "fanfare", item = 2973, itemAction = 3520, position = Position(32376, 31802, 7)},
    [2282] = {quest = "fanfare", item = 2955, position = Position(32390, 31769, 9)},
    [9212] = {quest = "alawar-vault", item = 3026, position = Position(32105, 31567, 9)},
    [9213] = {quest = "alawar-vault", item = 3301, position = Position(32109, 31567, 9)},
}

local function hasExpectedContents(container, expected)
    if not container:isContainer() then
        return false
    end
    local counts = {}
    for _, item in ipairs(container:getItems()) do
        local id = item:getId()
        if not expected[id] then
            return false
        end
        local count = ItemType(id):isStackable() and item:getCount() or 1
        counts[id] = (counts[id] or 0) + count
    end
    for id, count in pairs(expected) do
        if counts[id] ~= count then
            return false
        end
    end
    return true
end

local function cloneReward(chest, reward)
    if reward.emptyCorpse and chest:getSize() == 0 then
        if chest:getId() == reward.emptyCorpse and chest:getActionId() == 2001 and chest:isLoadedFromMap() then
            return Game.createItem(reward.item, 1)
        end
        return nil
    end
    if not reward.contents then
        local template = chest:getSize() == 1 and chest:getItem(0)
        if not template or template:getId() ~= reward.item then return nil end
        if reward.itemAction and template:getActionId() ~= reward.itemAction then return nil end
        if reward.bundle and not hasExpectedContents(template, reward.bundle) then return nil end
        local item = template:clone()
        if item and reward.prepare and not reward.prepare(item) then
            item:remove()
            return nil
        end
        if item and reward.missingMapItem then
            if not item:isContainer() or (item:getItemCountById(reward.missingMapItem) == 0
                and not item:addItem(reward.missingMapItem, 1)) then
                item:remove()
                return nil
            end
        end
        if item and reward.letter then
            local bag = Game.createItem(2853, 1)
            local letter = bag and bag:addItem(2819, 1)
            if not letter or not letter:setText(reward.letter) or bag:addItemEx(item) ~= RETURNVALUE_NOERROR then
                return nil
            end
            return bag
        end
        if not item or not reward.milkVial then
            return item
        end

        -- The converted map stores an empty special flask here.
        for _, content in ipairs(item:getItems()) do
            if content:getId() == 110 then
                local vial = Game.createItem(2874, FLUID_MILK)
                if not vial or not content:remove() or item:addItemEx(vial) ~= RETURNVALUE_NOERROR then
                    return nil
                end
                return item
            end
        end
        return nil
    end
    if chest:getSize() ~= #reward.contents then return nil end

    local expected = {}
    for _, id in ipairs(reward.contents) do expected[id] = (expected[id] or 0) + 1 end
    local bag = Game.createItem(2853, 1)
    if not bag then return nil end
    for index = 0, chest:getSize() - 1 do
        local template = chest:getItem(index)
        local id = template and template:getId()
        if not id or (expected[id] or 0) == 0 then return nil end
        local count = reward.stackCounts and reward.stackCounts[id]
        if count and template:getCount() ~= count then return nil end
        expected[id] = expected[id] - 1
        local item = template:clone()
        if not item or bag:addItemEx(item) ~= RETURNVALUE_NOERROR then return nil end
    end
    return bag
end

local action = Action()
function action.onUse(player, chest)
    local uid = chest:getUniqueId()
    local reward = chests[uid]
    if not reward or chest:getPosition() ~= reward.position or not chest:isContainer() then
        return false
    end

    if reward.minLevel and player:getLevel() < reward.minLevel and not player:getGroup():getAccess() then
        player:sendCancelMessage("You must be level " .. reward.minLevel .. " to claim this reward.")
        return true
    end

    local progress = player:questKV(reward.quest):scoped("chest")
    local key = tostring(uid)
    if progress:get(key) then
        player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already claimed this reward.")
        return true
    end

    local tile = uid == krendorakUid and Tile(krendorakPosition)
    if tile and tile:getItemById(krendorakFire) then
        player:sendCancelMessage("Use a Destroy Field Rune to clear the fire covering the corpse.")
        return true
    end

    if uid == 3314 then
        local ovenTile = Tile(Position(32623, 32189, 9))
        local oven = ovenTile and (ovenTile:getItemById(2535) or ovenTile:getItemById(2536))
        if not oven or not oven:isLoadedFromMap() then
            player:sendCancelMessage("Move the oven before opening the chest.")
            return true
        end
    end

    if uid == 9134 then
        local burner = Tile(Position(32616, 32222, 10))
        local door = Tile(Position(32620, 32199, 10))
        if not burner or not burner:getItemById(2773) then
            player:sendCancelMessage("Activate the burner before claiming this reward.")
            return true
        end
        if not door or not door:getItemById(6253) then
            player:sendCancelMessage("Unlock the reward room with the Golden Key.")
            return true
        end
    end

    local item = cloneReward(chest, reward)
    if not item then
        player:sendCancelMessage("The reward could not be created.")
        return true
    end
    local name = item:getName()
    local result = player:addItemEx(item)
    if result ~= RETURNVALUE_NOERROR then
        player:sendCancelMessage(Game.getReturnMessage(result))
        return true
    end

    progress:set(key, true)
    player:sendTextMessage(MESSAGE_INFO_DESCR, "You have found " .. name .. ".")
    return true
end

for uid in pairs(chests) do
    action:uid(uid)
end
action:register()
