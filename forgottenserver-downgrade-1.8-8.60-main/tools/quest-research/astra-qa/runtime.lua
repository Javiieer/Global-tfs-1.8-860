
-- Loaded by run.ps1 in a dedicated client copy. All connections are loopback.
if os.getenv("MATEUZ_ASTRA_QA") ~= "1" then return end
local qaWorld = "Alkurius Compat Test"
local runId = os.getenv("MATEUZ_ASTRA_TEST_RUN") or ""
local loginTimeout = (tonumber(os.getenv("MATEUZ_ASTRA_TEST_LOGIN_TIMEOUT")) or 30) * 1000
local qaPlayer = nil
local qaSteps = nil
local qaMessages = {}
local npcWords = ''
local npcName
local qaIndex = 0
local qaJobs = {}
local finished, passed, failed = false, 0, 0
local loginDeadline
local function point(x,y,z) return { x=x, y=y, z=z } end
local function coords(p) return p and (p.x .. "," .. p.y .. "," .. p.z) or "?" end
local function at(p) return coords(qaPlayer:getPosition()) == coords(p) end
local function qaLog(s) g_logger.info("QUESTQA " .. (qaPlayer and qaPlayer:getName() or "client") .. " " .. s) end

local function emit(kind, payload)
  g_logger.info("QUESTQA run " .. runId .. " " .. kind .. " " .. json.encode(payload))
end

local function finishRun(reason)
  if finished then return end
  finished = true
  qaLog("FINISHED")
  emit("END", {status = reason and "ERROR" or (failed == 0 and "PASS" or "FAIL"),
               reason = reason, expected = #qaJobs, passed = passed, failed = failed})
end

local function recordResult(status, reason, label, detail, attempts)
  if status == "PASS" then passed = passed + 1 else failed = failed + 1 end
  emit("CASE", {index = qaIndex, name = qaJobs[qaIndex].name, status = status,
                reason = reason, step = label, detail = detail, attempts = attempts,
                position = qaPlayer and coords(qaPlayer:getPosition()),
                health = qaPlayer and qaPlayer:getHealth()})
end

local function mapItem(pos, id)
  local tile = g_map.getTile(pos)
  if not tile then return nil end
  local ground = tile:getGround()
  if ground and ground:getId() == id then return ground end
  for _, item in ipairs(tile:getItems()) do
    if item:getId() == id then return item end
  end
end
local function hasMessage(fragment)
  for _, m in ipairs(qaMessages) do
    if m:lower():find(fragment:lower(), 1, true) then return true end
  end
  return false
end
local function itemCount(id)
  local n, found = 0, nil
  for i=1,10 do
    local item = qaPlayer:getInventoryItem(i)
    if item and item:getId() == id then
      n=n+(item:isStackable() and item:getCount() or 1)
      found=item
    end
  end
  for _, container in pairs(g_game.getContainers()) do
    for _, item in ipairs(container:getItems()) do
      if item:getId() == id then
        n=n+(item:isStackable() and item:getCount() or 1)
        found=item
      end
    end
  end
  return n,found
end
local function step(label, effect, success, limit, retry)
  qaSteps[#qaSteps+1]={label=label, effect=effect, success=success, limit=limit or 18, retry=retry}
end
local function walk(target, expected)
  expected=expected or target
  step("walk via "..coords(target).." => "..coords(expected),function()
    if at(expected) then return end
    local tile = g_map.getTile(target)
    if tile then
      for _, creature in ipairs(tile:getCreatures()) do
        if creature:isMonster() then
          if g_game.getAttackingCreature()~=creature then g_game.attack(creature) end
          return
        end
      end
    end
    local start=qaPlayer:getPosition()
    local dx,dy=target.x-start.x,target.y-start.y
    if math.max(math.abs(dx),math.abs(dy))==1 and start.z==target.z then
      local dirs={{NorthWest,North,NorthEast},{West,North,East},{SouthWest,South,SouthEast}}
      g_game.walk(dirs[dy+2][dx+2],false)
    else
      qaPlayer:autoWalk(target)
    end
  end,function() return at(expected) end,170,true)
end
local function openBag()
  step("open backpack",function()
    local bag=assert(qaPlayer:getInventoryItem(3),"no backpack slot")
    g_game.open(bag)
  end,function() return next(g_game.getContainers())~=nil end)
end
local function examineContainer(label, getItem, contents)
  local item
  step(label,function()
    item=assert(getItem(),"container absent")
    g_game.open(item)
  end,function()
    for _, container in pairs(g_game.getContainers()) do
      if container:getContainerItem():getId()==item:getId() then
        local counts={}
        for _, thing in ipairs(container:getItems()) do
          counts[thing:getId()]=(counts[thing:getId()] or 0)+(thing:isStackable() and thing:getCount() or 1)
        end
        for id,count in pairs(contents) do
          assert(counts[id]==count,"expected "..id.." x"..count.." got "..tostring(counts[id]))
          qaLog("container "..id.." x"..count)
        end
        return true
      end
    end
    return false
  end)
end
local function reward(pos, chestId, itemId, message, contents)
  step("reward "..itemId.." at "..coords(pos),function()
    assert(itemCount(itemId)==0,"already carrying "..itemId)
    qaMessages={}
    g_game.use(assert(mapItem(pos,chestId),"chest absent"))
  end,function() return hasMessage("you have found "..message) and itemCount(itemId)==1 end)
  if contents then
    examineContainer("reward contents "..itemId,function()
      local _,item=itemCount(itemId)
      return item
    end,contents)
  end
  step("repeat denied "..itemId.." at "..coords(pos),function()
    qaMessages={}
    g_game.use(assert(mapItem(pos,chestId),"chest absent for repeat"))
  end,function() return hasMessage("already claimed this reward") and itemCount(itemId)==1 end)
end

local function followRoute(route)
  for _,edge in ipairs(route) do
    local kind,via,dest,id=edge[1],point(unpack(edge[2])),point(unpack(edge[3])),edge[4]
    if kind=="walk" then
      walk(via,dest)
    else
      step(kind.." at "..coords(via).." => "..coords(dest),function()
        if at(dest) then return end
        local item=assert(mapItem(via,id),"floor transition object not visible")
        if kind=="rope" then
          g_game.useInventoryItemWith(3003,item,0)
        elseif kind=="use" then
          g_game.use(item)
        else
          error("unknown floor action "..kind)
        end
      end,function() return at(dest) end,35,true)
    end
  end
end

local function tell(label,word,expected)
  step(label,function()
    npcWords=""
    if word=="hi" then g_game.talk(word) else g_game.talkPrivate(11,npcName,word) end
  end,function() return npcWords:find(expected,1,true)~=nil end,34)
end

local function greet(name,reply)
  local reached
  step("approach "..name,function()
    npcName=name
    for _,creature in ipairs(g_map.getSpectators(qaPlayer:getPosition(),false)) do
      if creature:getName()==name then
        local position=creature:getPosition()
        local current=qaPlayer:getPosition()
        qaLog(name.." at "..coords(position))
        if math.max(math.abs(position.x-current.x),math.abs(position.y-current.y))<=2 then
          reached=current
          return
        end
        for _,offset in ipairs({{0,1},{0,-1},{1,0},{-1,0}}) do
          local candidate=point(position.x+offset[1],position.y+offset[2],position.z)
          local tile=g_map.getTile(candidate)
          if tile and tile:isWalkable() then
            reached=candidate
            qaPlayer:autoWalk(reached)
            return
          end
        end
      end
    end
  end,function() return reached and at(reached) end,30,true)
  tell("greet "..name,"hi",reply)
end

-- @ROUTES@
-- @SUITE@

local function nextPlayer()
  if finished then return end
  qaPlayer=nil
  qaIndex=qaIndex+1
  local job=qaJobs[qaIndex]
  if not job then
    return finishRun()
  end
  for _, ch in ipairs(G.characters or {}) do
    if (ch.name or ch.characterName) == job.name then
      loginDeadline = g_clock.millis() + loginTimeout
      CharacterList.doLoginExtended({
        characterName=job.name,worldName=qaWorld,worldHost="127.0.0.1",worldPort=7572,vocation="None"
      })
      return
    end
  end
  qaLog("FAIL login character absent "..job.name)
  recordResult("FAIL", "character_missing")
  scheduleEvent(nextPlayer,1000)
end

local function recordText(_, text)
  if qaPlayer and type(text)=="string" then
    qaMessages[#qaMessages+1]=text
    qaLog("message "..text)
  end
end

local activeIndex, exitStarted
local function recordTalk(name, _, _, text)
  if qaPlayer and name==npcName then
    npcWords=npcWords.." "..text:lower()
    qaLog(name..": "..text)
  end
end
local function pollPlayer()
  if finished then return end
  if g_game.isOnline() then
    local candidate=g_game.getLocalPlayer()
    local job=qaJobs[qaIndex]
    if job and candidate and candidate:getName()==job.name and g_game.getWorldName()==qaWorld and activeIndex~=qaIndex then
      loginDeadline=nil
      activeIndex=qaIndex
      qaPlayer=candidate
      qaSteps={}
      qaMessages={}
      npcName=nil
      npcWords=""
      qaLog("start "..coords(qaPlayer:getPosition()))
      connect(g_game,{onTextMessage=recordText,onTalk=recordTalk})
      local ix, attempt=1,0
      local lastHeal=0
      local function complete(status, reason, label, detail, attempts)
        local result=status
        if reason then result=result.." "..(label or reason).." "..(detail or reason) end
        qaLog(result.." position="..coords(qaPlayer:getPosition()).." health="..qaPlayer:getHealth())
        recordResult(status,reason,label,detail,attempts)
        disconnect(g_game,{onTextMessage=recordText,onTalk=recordTalk})
        exitStarted=true
        g_game.safeLogout()
        local completedIndex=qaIndex
        scheduleEvent(function()
          if exitStarted and qaIndex==completedIndex and g_game.isOnline() then g_game.forceLogout() end
        end,2000)
        scheduleEvent(function()
          if exitStarted and qaIndex==completedIndex then finishRun("logout_timeout") end
        end,8000)
      end
      local built, reason=pcall(job.run)
      if not built or #qaSteps==0 then
        complete("FAIL","invalid_case","preparing case",built and "no steps" or tostring(reason))
        scheduleEvent(pollPlayer,500)
        return
      end
      local caseIndex=qaIndex
      local function tick()
        if finished or qaIndex~=caseIndex or not qaPlayer or not g_game.isOnline() then return end
        local current=qaSteps[ix]
        if not current then return complete("PASS") end
        local ok, outcome=pcall(function()
          if qaPlayer:getHealth()<130 and itemCount(7876)>0 and g_clock.millis()-lastHeal>1350 then
            lastHeal=g_clock.millis()
            g_game.useInventoryItemWith(7876,qaPlayer,0)
          end
          if attempt==0 then current.effect() end
          local success=current.success(attempt)
          if not success and current.retry and attempt>0 and attempt%5==0 then current.effect() end
          return success
        end)
        if not ok then return complete("FAIL","assertion",current.label,tostring(outcome),attempt+1) end
        if outcome then
          qaLog("OK "..current.label.." position="..coords(qaPlayer:getPosition()))
          ix,attempt=ix+1,0
        else
          attempt=attempt+1
          if attempt>=current.limit then return complete("FAIL","step_timeout",current.label,nil,attempt) end
        end
        scheduleEvent(tick,240)
      end
      scheduleEvent(tick,1200)
    end
  elseif exitStarted then
    exitStarted=false
    qaPlayer=nil
    scheduleEvent(nextPlayer,1000)
  elseif qaPlayer then
    qaLog("FAIL disconnected during case")
    recordResult("FAIL", "disconnected")
    disconnect(g_game,{onTextMessage=recordText,onTalk=recordTalk})
    qaPlayer=nil
    scheduleEvent(nextPlayer,1000)
  end
  if loginDeadline and g_clock.millis()>=loginDeadline then
    if qaIndex>0 then recordResult("FAIL","character_login_timeout") end
    return finishRun(qaIndex==0 and "account_login_timeout" or "character_login_timeout")
  end
  if qaIndex<=#qaJobs then scheduleEvent(pollPlayer,500) end
end
scheduleEvent(function()
  local password=os.getenv("MATEUZ_ASTRA_TEST_PASSWORD")
  local account=os.getenv("MATEUZ_ASTRA_TEST_ACCOUNT")
  qaLog("READY "..runId)
  if not password or password=="" or not account or account=="" then
    return finishRun("missing_credentials")
  end
  local selected=os.getenv("MATEUZ_ASTRA_TEST_CASE")
  if selected and selected~="" then
    local matches={}
    for _,job in ipairs(qaJobs) do
      if job.name==selected then matches[#matches+1]=job end
    end
    qaJobs=matches
  end
  if #qaJobs==0 then return finishRun("no_cases") end
  g_app.setMaxFps(30)
  scheduleEvent(pollPlayer,500)
  local create=CharacterList.create
  CharacterList.create=function(...)
    create(...)
    if not finished and qaIndex==0 and loginDeadline then
      loginDeadline=nil
      scheduleEvent(nextPlayer,750)
    end
  end
  serverSelector:setCurrentOption("Alkurius Quest Test")
  local chosen=getServerInfoByName(serverSelector:getText():trim())
  if not chosen or chosen.loginLink ~= "127.0.0.1:7571:860" then
    return finishRun("unexpected_endpoint")
  end
  local onError, onLoginError=EnterGame.onError, EnterGame.onLoginError
  EnterGame.onError=function(...)
    if qaIndex==0 then finishRun("account_connection_error") end
    return onError(...)
  end
  EnterGame.onLoginError=function(...)
    if qaIndex==0 then finishRun("account_login_rejected") end
    return onLoginError(...)
  end
  rememberPasswordBox:setChecked(false)
  rememberEmailBox:setChecked(false)
  loginDeadline = g_clock.millis() + loginTimeout
  EnterGame.doLogin(account,password,"",nil,"")
end,2600)
