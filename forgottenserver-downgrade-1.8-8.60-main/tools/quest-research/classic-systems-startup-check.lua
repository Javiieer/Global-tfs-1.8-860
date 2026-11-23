-- Temporary startup probe for the isolated instance.
local probe = GlobalEvent("ClassicSystemsCheck")
local function capture(path, overrides)
    local captured = {}
    local function register(key)
        return function(self, id) captured[key .. id] = self end
    end
    local function object()
        return setmetatable({id=register("id"), uid=register("uid"), aid=register("aid")}, {
            __index=function() return function() end end,
        })
    end
    local env = setmetatable({Action=object, MoveEvent=object, Spell=object}, {__index=_G})
    for key, value in pairs(overrides or {}) do env[key] = value end
    local chunk
    if setfenv then
        chunk = assert(loadfile(path))
        setfenv(chunk, env)
    else
        chunk = assert(loadfile(path, "t", env))
    end
    chunk()
    return captured
end

function probe.onStartup()
    local function test(label, callback)
        local ok, errorMessage = pcall(callback)
        print("CLASSIC_CHECK " .. label .. ": " .. (ok and "OK" or tostring(errorMessage)))
    end
    test("citizenship and shrine routes", function()
        local routes = capture("data/scripts/movements/others/alkurius_classic_portals.lua")
        local levels, stored, currentTown = 100, {}, Town(1)
        local pos = Position(32369,32246,6)
        local player = {
            getPlayer=function(self) return self end,
            getPosition=function() return pos end, getLevel=function() return levels end,
            getTown=function() return currentTown end, setTown=function(_, town) currentTown=town end,
            teleportTo=function(_, target) assert(Tile(target), "Destination tile missing"); pos=target; return true end,
            sendTextMessage=function() end, sendCancelMessage=function() end, getStorageValue=function() return -1 end,
        }
        local route = {
            get=function(_, key) return stored[key] end,
            set=function(_, key, value) stored[key]=value end,
            remove=function(_, key) stored[key]=nil end,
        }
        player.questKV=function() return route end
        local function portal(uid) return {getUniqueId=function() return uid end} end
        for uid=9056,9068 do assert(routes["uid" .. uid].onStepIn(player, portal(uid))) end
        assert(currentTown:getId() == 14)
        routes.uid9057.onStepIn(player, portal(9057))
        assert(currentTown:getName() == "Thais" and pos == Position(32369,32241,7))
        for uid=9069,9116 do
            local event = routes["uid" .. uid]
            if event then
                assert(event.onStepIn(player, portal(uid), pos, pos))
                assert(stored.origin ~= nil, "Failed shrine entry " .. uid)
                assert(routes.aid9117.onStepIn(player))
                assert(stored.origin == nil, "Failed shrine return " .. uid)
            end
        end
        levels = 29
        local previous = pos
        routes.uid9073.onStepIn(player, portal(9073), pos, pos)
        assert(pos == previous and stored.origin == nil)
    end)

    test("four gems and mana/soul costs", function()
        local actions = capture("data/scripts/actions/others/classic_gem_enchanting.lua")
        for _, row in ipairs({{3029,150,675,2},{3030,146,676,1},{3032,158,677,2},{3033,154,678,1}}) do
            local mana, soul, spent, result = 1000, 10, 0, nil
            local gem = {getId=function() return row[1] end, getCount=function() return 2 end,
                transform=function(_, id, count) assert(count==2); result=id; return true end}
            local target = {isItem=function() return true end, getId=function() return row[2] end,
                getPosition=function() return Position(32369,32241,7) end}
            local player = {getLevel=function() return 30 end, isPremium=function() return true end,
                getVocation=function() return Vocation(row[4]) end, getMana=function() return mana end,
                getSoul=function() return soul end, addMana=function(_, n) mana=mana+n end,
                addSoul=function(_, n) soul=soul+n end, addManaSpent=function(_, n) spent=spent+n end}
            assert(ItemType(row[3]):isStackable())
            assert(actions["id" .. row[1]].onUse(player, gem, nil, target))
            assert(result==row[3] and mana==400 and soul==6 and spent==600)
        end
    end)

    test("potions and charge handling", function()
        local healing, mana, removed = 0, 0, 0
        local actions = capture("data/scripts/actions/others/potions.lua", {
            sendSupplyTracker=false,
            doTargetCombat=function(_, _, _, low, high) healing=healing + low; assert(high >= low) end,
        })
        local voc, level = 4, 80
        local effects = {sendSingleSoundEffect=function() end, sendMagicEffect=function() end}
        local player = {isPlayer=function() return true end, getLevel=function() return level end,
            getVocation=function() return Vocation(voc) end, getPosition=function() return effects end,
            addMana=function(_, n) mana=mana+n end, say=function() end, getInstanceId=function() return 0 end,
            addAchievementProgress=function() end}
        local function potion(id)
            return actions["id" .. id].onUse(player, {
                getId=function() return id end, remove=function(_, n) removed=removed+n; return true end,
            }, nil, nil)
        end
        assert(potion(266) and healing==125 and removed==1)
        assert(potion(238) and mana==0 and removed==1)
        voc, level = 1, 79
        assert(potion(238) and mana==0 and removed==1)
        level = 80
        assert(potion(238) and mana>=150 and mana<=250 and removed==2)
    end)

    test("IH and UH target another character", function()
        local other = {isCreature=function() return true end, isMonster=function() return false end,
            getId=function() return 2 end}
        local count = 0
        local overrides = {
            Creature=function() return other end, Variant=function(value) return value end,
            Combat=function() return {setParameter=function() end, setCallback=function() end,
                execute=function(_, _, target) assert(target==2); count=count+1; return true end} end,
        }
        for id, name in pairs({[4]="intense", [5]="ultimate"}) do
            local action = capture("data/scripts/spells/healing/" .. name .. "_healing_rune.lua", overrides)
            assert(action["id" .. id].onCastSpell({getId=function() return 1 end}, {getNumber=function() return 2 end}))
        end
        assert(count == 2)
    end)
    return true
end
probe:register()
