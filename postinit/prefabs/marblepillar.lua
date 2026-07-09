local _G = GLOBAL

local function MarblePillarPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:AddChanceLoot("chesspiece_pillar_sketch", 1.00)
    end
end

AddPrefabPostInit("marblepillar", MarblePillarPostInit)