local _G = GLOBAL

local function CritterLabPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.prototyper ~= nil then
        local _onactivate = inst.components.prototyper.onactivate
        
        inst.components.prototyper.onactivate = function(inst, doer, recipe)
            if _onactivate ~= nil then
                _onactivate(inst, doer, recipe)
            end

            local sketch = _G.SpawnPrefab("chesspiece_critters_sketch")

            if doer ~= nil then
                _G.LaunchAt(sketch, inst, doer, 1.15, 1)
            end
        end
    end
end

AddPrefabPostInit("critterlab", CritterLabPostInit)