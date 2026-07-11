local _G           = GLOBAL
local SKETCH_CANCE = TUNING.JES_COMMON_SKETCH_CHANCE + 0.20

local function AntlionPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:AddChanceLoot("chesspiece_spike_low_sketch", SKETCH_CANCE)
        inst.components.lootdropper:AddChanceLoot("chesspiece_castle_sketch",    SKETCH_CANCE)
    end
end

AddPrefabPostInit("antlion", AntlionPostInit)