local assets =
{
    Asset("ANIM", "anim/blueprint_sketch.zip"),
}

local JES_SKETCHES =
{
    { item = "chesspiece_glommer",     recipe = "chesspiece_glommer_builder",     image = "chesspiece_glommer_sketch"     },
    { item = "chesspiece_harp",        recipe = "chesspiece_harp_builder",        image = "chesspiece_harp_sketch"        },
    { item = "chesspiece_angel",       recipe = "chesspiece_angel_builder",       image = "chesspiece_angel_sketch"       },
    { item = "chesspiece_pillar",      recipe = "chesspiece_pillar_builder",      image = "chesspiece_pillar_sketch"      },
    { item = "chesspiece_comedy",      recipe = "chesspiece_comedy_builder",      image = "chesspiece_comedy_sketch"      },
    { item = "chesspiece_tragedy",     recipe = "chesspiece_tragedy_builder",     image = "chesspiece_tragedy_sketch"     },
    { item = "chesspiece_vase",        recipe = "chesspiece_vase_builder",        image = "chesspiece_vase_sketch"        },
    { item = "chesspiece_pawn2",       recipe = "chesspiece_pawn2_builder",       image = "chesspiece_pawn2_sketch"       },
    { item = "chesspiece_heart",       recipe = "chesspiece_heart_builder",       image = "chesspiece_heart_sketch"       },
    { item = "chesspiece_spike_low",   recipe = "chesspiece_spike_low_builder",   image = "chesspiece_spike_sketch"       },
    { item = "chesspiece_spike_med",   recipe = "chesspiece_spike_med_builder",   image = "chesspiece_spike_sketch"       },
    { item = "chesspiece_spike_big",   recipe = "chesspiece_spike_big_builder",   image = "chesspiece_spike_sketch"       },
    { item = "chesspiece_castle",      recipe = "chesspiece_castle_builder",      image = "chesspiece_castle_sketch"      },
    { item = "chesspiece_jawsbreaker", recipe = "chesspiece_jawsbreaker_builder", image = "chesspiece_jawsbreaker_sketch" },
    { item = "chesspiece_spiderqueen", recipe = "chesspiece_spiderqueen_builder", image = "chesspiece_spiderqueen_sketch" },
    { item = "chesspiece_spat",        recipe = "chesspiece_spat_builder",        image = "chesspiece_spat_sketch"        },
    { item = "chesspiece_critters",    recipe = "chesspiece_critters_builder",    image = "chesspiece_critters_sketch"    },
    { item = "chesspiece_chester",     recipe = "chesspiece_chester_builder",     image = "chesspiece_chester_sketch"     },
    { item = "chesspiece_shadowchess", recipe = "chesspiece_shadowchess_builder", image = "chesspiece_shadowchess_sketch" },
}

local function GetSketchID(item)
    for i, v in ipairs(JES_SKETCHES) do
        if v.item == item then
            return i
        end
    end
end

local function GetSketchIDFromName(name)
    for i, v in ipairs(JES_SKETCHES) do
        if name == subfmt(STRINGS.NAMES.SKETCH, { item = STRINGS.NAMES[string.upper(JES_SKETCHES[i].recipe)] }) then
            return i
        end
    end
end

local function OnSave(inst, data)
    data.sketchitem = JES_SKETCHES[inst.sketchid].item
end

local function OnLoad(inst, data)
    if not data then
        inst.sketchid = GetSketchIDFromName(inst.components.named.name) or 1
    else
        if data.sketchid then
            inst.sketchid = data.sketchid or 1
        elseif data.sketchitem then
            inst.sketchid = GetSketchID(data.sketchitem) or 1
        end
    end

    inst.components.named:SetName(subfmt(STRINGS.NAMES.SKETCH,
    {
        -- item = STRINGS.NAMES[string.upper(JES_SKETCHES[inst.sketchid].recipe)]
        item = STRINGS.NAMES[string.upper(JES_SKETCHES[inst.sketchid].item)]
    }))

    if JES_SKETCHES[inst.sketchid].image ~= nil then
        inst.components.inventoryitem:ChangeImageName(JES_SKETCHES[inst.sketchid].image)
    end
end

local function GetRecipeName(inst)
    return JES_SKETCHES[inst.sketchid].recipe
end

local function GetSpecificSketchPrefab(inst)
    return JES_SKETCHES[inst.sketchid].item.."_sketch"
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)
    MakeInventoryFloatable(inst, "med", nil, 0.75)

    inst.AnimState:SetBank("blueprint_sketch")
    inst.AnimState:SetBuild("blueprint_sketch")
    inst.AnimState:PlayAnimation("idle")

    inst:AddTag("sketch")
    inst:AddTag("_named")

    inst.pickupsound = "paper"

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:RemoveTag("_named")

    inst:AddComponent("named")
    inst:AddComponent("erasablepaper")
    inst:AddComponent("inventoryitem")

    inst:AddComponent("inspectable")
    inst.components.inspectable.nameoverride = "SKETCH"

    inst:AddComponent("fuel")
    inst.components.fuel.fuelvalue = TUNING.SMALL_FUEL

    inst.sketchid = 1

    inst.GetRecipeName = GetRecipeName
    inst.GetSpecificSketchPrefab = GetSpecificSketchPrefab

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad

    MakeHauntableLaunch(inst)

    return inst
end

local function MakeSketchPrefab(sketchid)
    return function()
        local inst = fn()

        if not TheWorld.ismastersim then
            return inst
        end

        inst.sketchid = sketchid

        inst.components.named:SetName(subfmt(STRINGS.NAMES.SKETCH,
        {
            item = STRINGS.NAMES[string.upper(JES_SKETCHES[inst.sketchid].item)]
        }))

        if JES_SKETCHES[sketchid].image ~= nil then
            inst.components.inventoryitem:ChangeImageName(JES_SKETCHES[sketchid].image)
        end

        return inst
    end
end

local JES_SKETCHES_DATA = {}

for i, v in ipairs(JES_SKETCHES) do
    local temp_assets = assets

    if v.image ~= nil then
        temp_assets =
        {
            Asset("IMAGE", "images/inventoryimages/jes_inventoryimages.tex"),
            Asset("ATLAS", "images/inventoryimages/jes_inventoryimages.xml"),
            Asset("ATLAS_BUILD", "images/inventoryimages/jes_inventoryimages.xml", 256),    
        }

        for _, asset in ipairs(assets) do
            table.insert(temp_assets, asset)
        end
    end

    table.insert(JES_SKETCHES_DATA, Prefab(v.item.."_sketch", MakeSketchPrefab(i), temp_assets))
end

return unpack(JES_SKETCHES_DATA)