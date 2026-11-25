local function greetSeymour()
  greet("Seymour","welcome to the academy")
  tell("finish the welcome topic","student","brilliant")
end

local function givePresent()
  tell("offer the present","box","suitable present box")
  step("exchange present for a Legion Helmet",function()
    assert(itemCount(2856)==1 and itemCount(3374)==0,"expected one present")
    npcWords=""
    g_game.talkPrivate(11,npcName,"yes")
  end,function()
    return npcWords:find("a helmet",1,true) and itemCount(2856)==0 and itemCount(3374)==1
  end,35)
end

local function collectPresent()
  local source=point(32149,32105,11)
  local oldCount
  local openContainers={}
  local backpackSlots={}
  step("collect the Present backpack",function()
    oldCount=itemCount(2854)
    for slot=1,10 do
      local bag=qaPlayer:getInventoryItem(slot)
      if bag and bag:getId()==2854 then backpackSlots[slot]=true end
    end
    for _,container in pairs(g_game.getContainers()) do openContainers[container:getId()]=true end
    qaMessages={}
    g_game.use(assert(mapItem(source,2472),"Present chest absent"))
  end,function() return hasMessage("you have found backpack") and itemCount(2854)==oldCount+1 end,30)
  step("inspect Present, cup, plate and jug",function()
    for slot=1,10 do
      local bag=qaPlayer:getInventoryItem(slot)
      if not backpackSlots[slot] and bag and bag:getId()==2854 then
        g_game.open(bag)
        return
      end
    end
    for _,container in pairs(g_game.getContainers()) do
      if container:getContainerItem():getId()==2854 then
        for _,item in ipairs(container:getItems()) do
          if item:getId()==2854 then g_game.open(item); return end
        end
      end
    end
    error("Present backpack absent from inventory")
  end,function()
    for _,container in pairs(g_game.getContainers()) do
      if not openContainers[container:getId()] and container:getContainerItem():getId()==2854 then
        local contents={}
        for _,item in ipairs(container:getItems()) do contents[item:getId()]=(contents[item:getId()] or 0)+1 end
        for _,id in ipairs({2856,2881,2905,7243}) do
          assert(contents[id]==1,"unexpected Present backpack item "..id)
        end
        return true
      end
    end
    return false
  end,30)
  step("Present chest rejects a second claim",function()
    qaMessages={}
    g_game.use(assert(mapItem(source,2472)))
  end,function() return hasMessage("already claimed this reward") and itemCount(2856)==1 end,30)
end

local function passages()
  local mud=point(32149,32110,11)
  local rock=point(32145,32101,11)
  local lever=point(32148,32105,11)
  local door=point(32145,32100,11)
  step("pick opens the mud above the Copper Key",function()
    g_game.useInventoryItemWith(3456,assert(mapItem(mud,355),"mud missing"),0)
  end,function() return mapItem(mud,394)~=nil end,30)
  walk(mud,point(32149,32110,12))
  followRoute(bearRoutes.key)
  reward(point(32150,32112,12),2472,2970,"copper key")
  followRoute({{"use",{32149,32110,12},{32149,32111,11},1948}})
  followRoute(bearRoutes.lever)
  collectPresent()
  step("lever removes the blocking rock",function()
    assert(mapItem(rock,1791),"rock absent before first use")
    g_game.use(assert(mapItem(lever,2772),"lever missing"))
  end,function() return not mapItem(rock,1791) and mapItem(lever,2773)~=nil end,28)
  followRoute(bearRoutes.door)
  step("door remains locked until the key is used",function()
    qaMessages={}
    g_game.use(assert(mapItem(door,1631),"locked door not visible"))
  end,function() return hasMessage("locked") and mapItem(door,1631)~=nil end,26)
  step("Copper Key 4601 unlocks the door",function()
    g_game.useInventoryItemWith(2970,assert(mapItem(door,1631)),0)
  end,function() return mapItem(door,1632)~=nil or mapItem(door,1633)~=nil end,30)
  step("open the unlocked door",function()
    if not mapItem(door,1633) then g_game.use(assert(mapItem(door,1632))) end
  end,function() return mapItem(door,1633)~=nil end,30)
  walk(door)
  walk(point(32145,32099,11))
end

qaJobs = {
  {name="Rook Gift Cargo",run=function()
    openBag()
    greetSeymour()
    tell("offer the present with limited capacity","box","suitable present box")
    step("failed delivery keeps the gift",function()
      qaLog("free capacity "..qaPlayer:getFreeCapacity())
      qaMessages={}
      g_game.talkPrivate(11,npcName,"yes")
    end,function()
      return (hasMessage("capacity") or hasMessage("enough room")) and itemCount(2856)==1 and itemCount(3374)==0
    end,25)
    step("free capacity by dropping the shield",function()
      local shield=assert(qaPlayer:getInventoryItem(5))
      assert(shield:getId()==3430)
      g_game.move(shield,qaPlayer:getPosition(),1)
    end,function() return not qaPlayer:getInventoryItem(5) end,25)
    step("retry exchanges the preserved present",function()
      npcWords=""
      g_game.talkPrivate(11,npcName,"yes")
    end,function()
      return npcWords:find("a helmet",1,true) and itemCount(2856)==0 and itemCount(3374)==1
    end,35)
  end},
  {name="Rook Bear Walker",run=function()
    openBag()
    followRoute(bearRoutes.inbound)
    passages()
    followRoute(bearRoutes.chain)
    reward(point(32141,32097,11),2472,3358,"chain armor")
    followRoute(bearRoutes.helmet)
    reward(point(32144,32096,11),2472,3354,"brass helmet")
    followRoute(bearRoutes.arrows)
    reward(point(32146,32097,11),2472,2853,"bag",{[3031]=40,[3447]=12})
    followRoute(bearRoutes.mainExit)
    walk(point(32145,32100,11))
    walk(point(32145,32099,11))
    followRoute(bearRoutes.grate)
    followRoute({{"use",{32141,32096,11},{32141,32096,12},435}})
    followRoute(bearRoutes.alternate)
    step("lever replaces the rock after exiting",function()
      g_game.use(assert(mapItem(point(32148,32105,11),2773),"open lever missing"))
    end,function() return mapItem(point(32145,32101,11),1791)~=nil end,26)
    followRoute(bearRoutes.returnToAcademy)
    greetSeymour()
    givePresent()
  end},
}
