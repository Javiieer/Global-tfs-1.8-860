-- Exercises case isolation and the summary with the existing Rookgaard fixture.
qaJobs = {
  {name="QA Missing Character",run=function() end},
  {name="Rook Gift Cargo",run=function() end},
  {name="Rook Gift Cargo",run=function()
    step("intentional assertion",function()
      error("qa assertion fixture")
    end,function() return false end)
  end},
  {name="Rook Gift Cargo",run=function()
    step("intentional step timeout",function() end,function() return false end,3)
  end},
  {name="Rook Gift Cargo",run=function()
    step("confirm character stays online",function() end,function()
      return qaPlayer:getHealth()>0
    end)
  end},
}
