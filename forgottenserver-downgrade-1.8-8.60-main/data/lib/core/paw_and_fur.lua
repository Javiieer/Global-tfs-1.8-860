-- Classic Killing in the Name Of / Paw and Fur helpers.
-- The Alkurius scripts expect these Player methods; Mateuz does not bind them in C++.
local pawAndFur = Storage.Quest.U8_5.KillingInTheNameOf

function Player.getPawAndFurPoints(self)
	return math.max(self:getStorageValue(pawAndFur.Points), 0)
end

function Player.getPawAndFurRank(self)
	local points = self:getPawAndFurPoints()
	if points >= 100 then
		return 6 -- Elite Hunter
	elseif points >= 70 then
		return 5 -- Trophy Hunter
	elseif points >= 40 then
		return 4 -- Big Game Hunter
	elseif points >= 20 then
		return 3 -- Ranger
	elseif points >= 10 then
		return 2 -- Huntsman
	elseif self:getStorageValue(PlayerStorageKeys.killingInTheNameOfJoin) == 1 then
		return 1 -- Member
	end
	return 0 -- Unranked
end
