-- ConvensionalMissile
-- Author: Professional
-- DateCreated: 1/12/2026 6:14:44 PM
--------------------------------------------------------------
function OnConvensionalMissileStrike(iX, iY, playerID, eWMD)
	local damageAmount = 80
	if eWMD == GameInfo.WMDs["WMD_CONVENTIONAL_MISSILE"].Index then
        local plot = Map.GetPlot(iX, iY)
        if plot ~= nil then
            local units = Units.GetUnitsInPlot(plot)
			for _, unit in ipairs(units) do
				if targetUnit and targetUnit:GetOwner() ~= playerID then
					targetUnit:ChangeDamage(damageAmount)
					print("Dealt " .. damageAmount .. " damage to enemy unit on " .. targetX .. "," .. targetY)
				end
			end
        end
    end
end

Events.WMDStruck.Add(OnConvensionalMissileStrike)