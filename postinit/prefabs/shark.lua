local _G            = GLOBAL
local SKETCH_CHANCE = TUNING.JES_COMMON_SKETCH_CHANCE

local function SharkPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:AddChanceLoot("chesspiece_jawsbreaker_sketch", SKETCH_CHANCE + 0.10)
    end
end

AddPrefabPostInit("shark", SharkPostInit)