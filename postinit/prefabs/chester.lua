local _G = GLOBAL

local function DropChesspieceSketch(inst)
    if _G.TheWorld.state.isfullmoon and not inst.dropping_sketch then
        if inst.components.container ~= nil and not inst.components.container:IsOpen() then
            local papyrus = nil
            local featherpencil = nil

            for i = 1, inst.components.container:GetNumSlots() do
                local item = inst.components.container:GetItemInSlot(i)

                if item ~= nil then
                    if item.prefab == "papyrus" then
                        papyrus = item
                    elseif item.prefab == "featherpencil" then
                        featherpencil = item
                    end
                end
            end

            if papyrus ~= nil and featherpencil ~= nil then
                inst.components.container:RemoveItem(papyrus):Remove()
                inst.components.container:RemoveItem(featherpencil):Remove()

                inst.dropping_sketch = true

                inst:DoTaskInTime(1, function()
                    inst.sg:GoToState("open")
                end)

                inst:DoTaskInTime(2, function()
                    local x, y, z = inst.Transform:GetWorldPosition()
                    local witness = _G.FindClosestPlayerInRangeSq(x, y, z, 10 * 10)

                    -- Only drop the sketch if someone is nearby.
                    if witness ~= nil then
                        local sketch = _G.SpawnPrefab("chesspiece_chester_sketch")

                        if sketch ~= nil then
                            sketch.Transform:SetPosition(x, y, z)
                            _G.LaunchAt(sketch, inst, witness, 1, 1)
                        end
                    end
                end)

                inst:DoTaskInTime(3, function()
                    inst.sg:GoToState("close")
                    inst.dropping_sketch = nil
                end)
            end
        end
    end
end

local function ChesterPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    inst:ListenForEvent("onclose", DropChesspieceSketch)
    inst:WatchWorldState("isfullmoon", DropChesspieceSketch)
end

AddPrefabPostInit("chester", ChesterPostInit)