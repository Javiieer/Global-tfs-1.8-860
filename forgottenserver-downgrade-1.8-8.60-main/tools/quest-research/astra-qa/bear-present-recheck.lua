
local function rejectClaim(position, item)
  local previousCount
  step("saved claim rejects another reward at "..coords(position),function()
    previousCount=itemCount(item)
    qaMessages={}
    g_game.use(assert(mapItem(position,2472),"quest chest absent"))
  end,function()
    return hasMessage("already claimed this reward") and itemCount(item)==previousCount
  end,30)
end

qaJobs = {
  {name="Rook Bear Walker",run=function()
    local mud=point(32149,32110,11)
    local lever=point(32148,32105,11)
    local rock=point(32145,32101,11)
    local door=point(32145,32100,11)
    step("start next session outside the mud",function() end,function()
      return at(point(32149,32111,11))
    end)
    openBag()
    step("open reset mud",function()
      g_game.useInventoryItemWith(3456,assert(mapItem(mud,355),"restart the isolated server first"),0)
    end,function() return mapItem(mud,394)~=nil end,30)
    walk(mud,point(32149,32110,12))
    followRoute(bearRoutes.key)
    rejectClaim(point(32150,32112,12),2970)
    followRoute({{"use",{32149,32110,12},{32149,32111,11},1948}})
    followRoute(bearRoutes.lever)
    rejectClaim(point(32149,32105,11),2854)
    step("open reset passage",function()
      g_game.use(assert(mapItem(lever,2772),"reset lever missing"))
    end,function() return not mapItem(rock,1791) and mapItem(lever,2773)~=nil end,30)
    followRoute(bearRoutes.door)
    step("use the retained Copper Key",function()
      g_game.useInventoryItemWith(2970,assert(mapItem(door,1631),"reset locked door missing"),0)
    end,function() return mapItem(door,1632)~=nil or mapItem(door,1633)~=nil end,30)
    step("open the unlocked door",function()
      if not mapItem(door,1633) then g_game.use(assert(mapItem(door,1632))) end
    end,function() return mapItem(door,1633)~=nil end,30)
    walk(door)
    walk(point(32145,32099,11))
    followRoute(bearRoutes.chain)
    rejectClaim(point(32141,32097,11),3358)
    followRoute(bearRoutes.helmet)
    rejectClaim(point(32144,32096,11),3354)
    followRoute(bearRoutes.arrows)
    rejectClaim(point(32146,32097,11),2853)
  end},
}
