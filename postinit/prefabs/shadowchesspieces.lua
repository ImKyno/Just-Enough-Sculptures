local _G                = GLOBAL
local SHADOWCHESSPIECES = { "shadow_bishop", "shadow_knight", "shadow_rook" }

local function ShadowChessPiecesPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        local _lootsetupfn = inst.components.lootdropper.lootsetupfn

        inst.components.lootdropper:SetLootSetupFn(function(lootdropper, ...)
            local ret = _lootsetupfn(lootdropper, ...)

            if lootdropper.inst.level >= 3 and lootdropper.loot ~= nil then
                table.insert(lootdropper.loot, "chesspiece_shadowchess_sketch")
            end

            return ret
        end)
    end
end

for k, v in pairs(SHADOWCHESSPIECES) do
    AddPrefabPostInit(v, ShadowChessPiecesPostInit)
end