local _G            = GLOBAL
local SKETCH_CHANCE = TUNING.JES_COMMON_SKETCH_CHANCE

local function MarblePillarPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:AddChanceLoot("chesspiece_pillar_sketch", SKETCH_CHANCE + 0.90)
    end
end

AddPrefabPostInit("marblepillar", MarblePillarPostInit)