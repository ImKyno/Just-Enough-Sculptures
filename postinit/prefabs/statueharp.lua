local _G = GLOBAL

local function StatueHarpPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:AddChanceLoot("chesspiece_harp_sketch",  1.00)
        inst.components.lootdropper:AddChanceLoot("chesspiece_angel_sketch", 0.10)
    end
end

AddPrefabPostInit("statueharp", StatueHarpPostInit)