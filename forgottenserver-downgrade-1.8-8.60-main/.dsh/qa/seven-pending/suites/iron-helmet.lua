-- Iron Helmet — Suite de prueba para el Tester Bot
-- Quest: Iron Helmet Quest (8.60)
-- ESTADO: requiere investigación humana
-- No se encontró script dedicado en data/scripts/quests/ ni data/scripts/actions/

qaJobs = {
    {name="Iron Helmet Investigator",run=function()
        step("investigate Iron Helmet quest location",function()
            qaLog("Iron Helmet Quest: no script found, manual investigation required")
        end,function() return true end,5)
    end},
}
