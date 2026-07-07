local JES_CHESSPIECES_MATERIALS = require("jes_chesspieces_materials")

local function GenerateNewChesspieces(basename, material, loottable)
    local chesspiece_prefab = "chesspiece_"..basename.."_"..material
    local chesspiece_build  = "swap_chesspiece_"..basename.."_"..material

    local assets =
    {
        Asset("ANIM", "anim/"..chesspiece_build..".zip"),

        Asset("IMAGE", "images/inventoryimages/jes_inventoryimages.tex"),
        Asset("ATLAS", "images/inventoryimages/jes_inventoryimages.xml"),
        Asset("ATLAS_BUILD", "images/inventoryimages/jes_inventoryimages.xml", 256),
    }

    local function OnWorked(inst)
        if inst.components.lootdropper ~= nil then
            inst.components.lootdropper:DropLoot()
        end

        local fx = SpawnPrefab("collapse_small")
        fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
        fx:SetMaterial("stone")

        inst:Remove()
    end

    local function OnEquip(inst, owner)
        if owner ~= nil then
            owner.AnimState:OverrideSymbol("swap_body", inst.prefab_build, "swap_body")
        end
    end

    local function OnUnequip(inst, owner)
        if owner ~= nil then
            owner.AnimState:ClearOverrideSymbol("swap_body")
        end
    end

    local function fn()
        local inst = CreateEntity()

        inst.prefab_name  = chesspiece_prefab
        inst.prefab_build = chesspiece_build

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddNetwork()

        local PHYSICS_RADIUS = .45

        MakeHeavyObstaclePhysics(inst, PHYSICS_RADIUS)
        inst:SetPhysicsRadiusOverride(PHYSICS_RADIUS)

        inst.AnimState:SetBank("chesspiece")
        inst.AnimState:SetBuild(inst.prefab_build)
        inst.AnimState:PlayAnimation("idle")

        inst:AddTag("heavy")
        inst.gymweight = JES_CHESSPIECES_MATERIALS[material].gymweight

        inst:SetPrefabNameOverride("chesspiece_"..basename)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("submersible")
        inst:AddComponent("inspectable")

        inst:AddComponent("lootdropper")
        inst.components.lootdropper:SetLoot(JES_CHESSPIECES_MATERIALS[material].loot)

        inst:AddComponent("symbolswapdata")
        inst.components.symbolswapdata:SetData(inst.prefab_build, "swap_body")

        inst:AddComponent("hauntable")
        inst.components.hauntable:SetHauntValue(TUNING.HAUNT_TINY)

        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.cangoincontainer = false
        inst.components.inventoryitem:SetSinks(true)

        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
        inst.components.workable:SetOnFinishCallback(OnWorked)
        inst.components.workable:SetWorkLeft(TUNING.JES_CHESSPIECES_WORKLEFT)

        inst:AddComponent("heavyobstaclephysics")
        inst.components.heavyobstaclephysics:SetRadius(PHYSICS_RADIUS)

        inst:AddComponent("equippable")
        inst.components.equippable.equipslot = EQUIPSLOTS.BODY
        inst.components.equippable:SetOnEquip(OnEquip)
        inst.components.equippable:SetOnUnequip(OnUnequip)
        inst.components.equippable.walkspeedmult = TUNING.HEAVY_SPEED_MULT

        return inst
    end

    return Prefab(chesspiece_prefab, fn, assets)
end

return GenerateNewChesspieces