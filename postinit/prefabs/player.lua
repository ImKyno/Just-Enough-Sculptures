local _G           = GLOBAL
local SKETCH_CANCE = TUNING.JES_COMMON_SKETCH_CHANCE

local function PlayerPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    if inst.components.trader ~= nil then
        local _onaccept = inst.components.trader.onaccept

        inst.components.trader.onaccept = function(inst, giver, item, ...)
            if item ~= nil and item.prefab == "reviver" and inst:HasTag("playerghost") then
                if math.random() < SKETCH_CANCE then
                    local sketch = _G.SpawnPrefab("chesspiece_heart_sketch")

                    if giver ~= nil then
                        _G.LaunchAt(sketch, inst, giver, 1, 1)
                    end
                end
            end

            if _onaccept ~= nil then
                return _onaccept(inst, giver, item, ...)
            end
        end
    end
end

AddPlayerPostInit(PlayerPostInit)