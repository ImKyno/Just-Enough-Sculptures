local _G      = GLOBAL
local require = _G.require

local INIT_STRINGS =
{
    "strings",
}

for _, v in pairs(INIT_STRINGS) do
    require("strings/jes_"..v)
end

modimport("main/init_main")

-- Not to be confused with the above, this is game env instead of mod env.
-- NEEDS TO BE LOADED AFTER STRINGS AND MAIN IMPORTS.
require("jes_main")

modimport("postinit/init_postinit")

-- Drops statues in a perfect grid. Currently for debug only.
if TUNING.JES_DEBUG_MODE then
    AddComponentPostInit("inventory", function(self)
        local _DropItemFromInvTile = self.DropItemFromInvTile

        self.DropItemFromInvTile = function(self, item, single, ...)
            if not item.components.inventoryitem.cangoincontainer then
                local player = self.inst
                local playercontroller = player.components.playercontroller

                if not player.sg:HasStateTag("busy") and self:CanAccessItem(item) and playercontroller then
                    local pos = playercontroller:GetRemotePredictPosition() or player:GetPosition()
                    
                    pos.x = math.floor(pos.x) + 0.5
                    pos.z = math.floor(pos.z) + 0.5

                    local act = _G.BufferedAction(player, nil, _G.ACTIONS.DROP, item, pos)
                    player.components.locomotor:PushAction(act, true)
                end
            else
                DropItemFromInvTile(self, item, single, ...)
            end
        end
    end)
end