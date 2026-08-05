local _G            = GLOBAL
local SKETCH_CHANCE = TUNING.JES_ALWAYS_SKETCH_CHANCE

local function SpiderQueenPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:AddChanceLoot("chesspiece_spiderqueen_sketch", SKETCH_CHANCE)
    end
end

AddPrefabPostInit("spiderqueen", SpiderQueenPostInit)