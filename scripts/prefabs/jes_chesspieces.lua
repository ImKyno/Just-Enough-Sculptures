local JES_CHESSPIECES = require("jes_chesspieces_data").JES_CHESSPIECES
local PHYSICS_RADIUS  = .45

local MATERIALS =
{
    { name = "marble",    prefab = "marble",    inv_suffix = ""           },
    { name = "stone",     prefab = "cutstone",  inv_suffix = "_stone"     },
    { name = "moonglass", prefab = "moonglass", inv_suffix = "_moonglass" },
}

local function GetBuildName(pieceid, materialid)
    local build = "swap_chesspiece_"..JES_CHESSPIECES[pieceid].name

    if materialid then
        build = build.."_"..MATERIALS[materialid].name
    end

    return build
end

local function SetMaterial(inst, materialid)
    inst.materialid = materialid

    local build = GetBuildName(inst.pieceid, materialid)
    inst.AnimState:SetBuild(build)

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:SetLoot({MATERIALS[materialid].prefab})
    end

    if inst.components.symbolswapdata ~= nil then
        inst.components.symbolswapdata:SetData(build, "swap_body")
    end

    local inv_image_suffix = (materialid ~= nil and MATERIALS[materialid].inv_suffix) or ""

    if inst.components.inventoryitem ~= nil then
        inst.components.inventoryitem:ChangeImageName("chesspiece_"..JES_CHESSPIECES[inst.pieceid].name..inv_image_suffix)
    end
end

local function OnEquip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_body", GetBuildName(inst.pieceid, inst.materialid), "swap_body")
end

local function OnUnequip(inst, owner)
    owner.AnimState:ClearOverrideSymbol("swap_body")
end

local function OnWorked(inst)
    local is_moonglass = (inst.materialid ~= nil and MATERIALS[inst.materialid].name == "moonglass")
    local rook_sized_collapse

    if not is_moonglass then
        inst.SoundEmitter:PlaySound("dontstarve/wilson/rock_break")
    end

    if inst.components.lootdropper ~= nil then
        inst.components.lootdropper:DropLoot()
    end

    local fx = SpawnPrefab("collapse_small")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("stone")

    inst:Remove()
end

local function OnSave(inst, data)
    data.materialid = inst.materialid
end

local function OnLoad(inst, data)
    if data ~= nil then
        SetMaterial(inst, data.materialid or 1)
    end
end

local function MakeChesspiece(pieceid, materialid)
    local build = GetBuildName(pieceid, materialid)

    local assets =
    {
        Asset("ANIM", "anim/chesspiece.zip"),

        Asset("IMAGE", "images/inventoryimages/jes_inventoryimages.tex"),
        Asset("ATLAS", "images/inventoryimages/jes_inventoryimages.xml"),
        Asset("ATLAS_BUILD", "images/inventoryimages/jes_inventoryimages.xml", 256),
    }

    local prefabs =
    {
        "collapse_small",
        "splash_green",
        "underwater_salvageable",
    }

    if materialid then
        table.insert(prefabs, MATERIALS[materialid].prefab)
        table.insert(assets, Asset("ANIM", "anim/"..build..".zip"))
    else
        for m = 1, #MATERIALS do
            local p = "chesspiece_" .. JES_CHESSPIECES[pieceid].name .. "_" .. MATERIALS[m].name
            table.insert(prefabs, p)
        end
    end

    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
        inst.entity:AddNetwork()

        local scale = JES_CHESSPIECES[pieceid].trans or 1
        inst.Transform:SetScale(scale, scale, scale)

        MakeHeavyObstaclePhysics(inst, PHYSICS_RADIUS)
        inst:SetPhysicsRadiusOverride(PHYSICS_RADIUS)

        inst.AnimState:SetBank("chesspiece")
        inst.AnimState:SetBuild("swap_chesspiece_"..JES_CHESSPIECES[pieceid].name.."_marble")
        inst.AnimState:PlayAnimation("idle")

        inst:AddTag("heavy")
        inst:AddTag("jes_chesspiece") -- If anything needs to call our chesspieces.

        inst.gymweight = JES_CHESSPIECES[pieceid].gymweight or 2

        inst:SetPrefabName("chesspiece_"..JES_CHESSPIECES[pieceid].name)

        if JES_CHESSPIECES[pieceid].common_postinit ~= nil then
            JES_CHESSPIECES[pieceid].common_postinit(inst)
        end

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("lootdropper")
        inst:AddComponent("submersible")

        inst:AddComponent("inspectable")
        inst.components.inspectable.nameoverride = JES_CHESSPIECES[pieceid].nameoverride or nil

        inst:AddComponent("heavyobstaclephysics")
        inst.components.heavyobstaclephysics:SetRadius(PHYSICS_RADIUS)

        inst:AddComponent("symbolswapdata")
        inst.components.symbolswapdata:SetData(build, "swap_body")

        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.cangoincontainer = false
        inst.components.inventoryitem:SetSinks(true)

        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
        inst.components.workable:SetOnFinishCallback(OnWorked)
        inst.components.workable:SetWorkLeft(TUNING.JES_CHESSPIECES_WORKLEFT)

        inst:AddComponent("equippable")
        inst.components.equippable.equipslot = EQUIPSLOTS.BODY
        inst.components.equippable:SetOnEquip(OnEquip)
        inst.components.equippable:SetOnUnequip(OnUnequip)
        inst.components.equippable.walkspeedmult = TUNING.HEAVY_SPEED_MULT

        inst:AddComponent("hauntable")
        inst.components.hauntable:SetHauntValue(TUNING.HAUNT_TINY)

        inst.OnLoad = OnLoad
        inst.OnSave = OnSave

        inst.pieceid = pieceid

        if materialid then
            SetMaterial(inst, materialid)
        end

        if JES_CHESSPIECES[pieceid].master_postinit ~= nil then
            JES_CHESSPIECES[pieceid].master_postinit(inst)
        end

        return inst
    end

    local prefabname = materialid and ("chesspiece_"..JES_CHESSPIECES[pieceid].name.."_"..MATERIALS[materialid].name)
    or ("chesspiece_"..JES_CHESSPIECES[pieceid].name)

    return Prefab(prefabname, fn, assets, prefabs)
end

local function OnBuilt(inst, builder)
    local prototyper = builder.components.builder.current_prototyper

    if prototyper ~= nil and prototyper.CreateItem ~= nil then
        prototyper:CreateItem("chesspiece_"..JES_CHESSPIECES[inst.pieceid].name)
    else
        local piece = SpawnPrefab("chesspiece_"..JES_CHESSPIECES[inst.pieceid].name.."_marble")
        piece.Transform:SetPosition(builder.Transform:GetWorldPosition())
    end

    inst:Remove()
end

local function MakeBuilder(pieceid)
    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()

        inst:AddTag("CLASSIFIED")

        inst.persists = false
        inst:DoTaskInTime(0, inst.Remove)

        -- inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        inst.pieceid = pieceid
        inst.OnBuiltFn = OnBuilt

        return inst
    end

    return Prefab("chesspiece_"..JES_CHESSPIECES[pieceid].name.."_builder", fn, nil, { "chesspiece_"..JES_CHESSPIECES[pieceid].name })
end

local JES_CHESSPIECES_DATA = {}

for p = 1, #JES_CHESSPIECES do
    table.insert(JES_CHESSPIECES_DATA, MakeChesspiece(p))
    table.insert(JES_CHESSPIECES_DATA, MakeBuilder(p))

    for m = 1, #MATERIALS do
        table.insert(JES_CHESSPIECES_DATA, MakeChesspiece(p, m))
    end
end

return unpack(JES_CHESSPIECES_DATA)