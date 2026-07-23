local _G            = GLOBAL
local SKETCH_CHANCE = TUNING.JES_COMMON_SKETCH_CHANCE

local function StatueHarpPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:AddChanceLoot("chesspiece_harp_sketch",  SKETCH_CHANCE + 0.90)
        inst.components.lootdropper:AddChanceLoot("chesspiece_angel_sketch", SKETCH_CHANCE)
    end
end

AddPrefabPostInit("statueharp", StatueHarpPostInit)