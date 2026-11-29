-- Outlaw Camp — Suite de prueba para el Tester Bot
-- Quest: The Outlaw Camp Quest (8.60)
-- Scripts: data/scripts/quests/alkurius/outlaw_circuit.lua (UID 3401, 3402), outlaw_oven.lua (UID 3400)
-- Referencia: https://tibia-wiki.com/8.60/en/quests/The_Outlaw_Camp_Quest

local UPPER_LEVER = point(32594,32212,9)   -- UID 3401
local LOWER_LEVER = point(32616,32222,10)  -- UID 3402
local OVEN_LEVER  = point(32614,32173,9)   -- UID 3400
local TRAY_POS = point(32594,32214,9)
local RECEIVER_POS = point(32613,32220,10)
local BARREL_SLOT = point(32614,32209,10)

local ITEM = {
    PowerRing = 3050,
    Barrel = 2523,
}

local function outlawCircuit()
    walk(TRAY_POS,TRAY_POS)

    step("place Power Ring on tray",function()
        assert(itemCount(ITEM.PowerRing)>=1,"power ring missing")
        g_game.use(assert(mapItem(TRAY_POS,ITEM.PowerRing),"tray missing"))
    end,function() return itemCount(ITEM.PowerRing)==0 end,30)

    step("activate upper lever UID 3401",function()
        g_game.use(assert(mapItem(UPPER_LEVER,2772),"upper lever missing"))
    end,function() return mapItem(UPPER_LEVER,2773)~=nil end,30)

    walk(BARREL_SLOT,BARREL_SLOT)

    step("place barrel in slot",function()
        assert(itemCount(ITEM.Barrel)>=1,"barrel missing")
        g_game.use(assert(mapItem(BARREL_SLOT,ITEM.Barrel),"barrel slot missing"))
    end,function() return itemCount(ITEM.Barrel)==0 end,30)

    step("activate lower lever UID 3402",function()
        g_game.use(assert(mapItem(LOWER_LEVER,2772),"lower lever missing"))
    end,function() return mapItem(LOWER_LEVER,2773)~=nil end,30)

    walk(OVEN_LEVER,OVEN_LEVER)

    step("activate oven lever UID 3400",function()
        g_game.use(assert(mapItem(OVEN_LEVER,2772),"oven lever missing"))
    end,function() return mapItem(OVEN_LEVER,2773)~=nil end,30)
end

qaJobs = {
    {name="Outlaw Camp Walker",run=function()
        openBag()
        outlawCircuit()
    end},
}
