local _G = GLOBAL

local function StatueMarblePostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.workable ~= nil then
        local _onfinish = inst.components.workable.onfinish

        inst.components.workable:SetOnFinishCallback(function(inst, worker)
            if old_onfinish then
                _onfinish(inst, worker)
            end

            if inst.components.lootdropper ~= nil then
                if inst.typeid == 1 then
                    inst.components.lootdropper:SpawnLootPrefab("chesspiece_tragedy_sketch")
                elseif inst.typeid == 2 then
                    inst.components.lootdropper:SpawnLootPrefab("chesspiece_comedy_sketch")
                elseif inst.typeid == 3 then
                    inst.components.lootdropper:SpawnLootPrefab("chesspiece_vase_sketch")
                elseif inst.typeid == 4 then
                    inst.components.lootdropper:SpawnLootPrefab("chesspiece_pawn2_sketch")
                end
            end
        end)
    end
end

AddPrefabPostInit("statue_marble", StatueMarblePostInit)