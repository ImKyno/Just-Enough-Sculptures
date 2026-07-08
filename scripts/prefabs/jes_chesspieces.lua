local JES_CHESSPIECES_DATA     = require("jes_chesspieces_data")
local JES_CHESSPIECES_TEMPLATE = require("jes_chesspieces_template")

local JES_CHESSPIECES = {}

local function BuilderOnBuilt(inst, builder)
    local prototyper = builder.components.builder.current_prototyper

    if prototyper ~= nil and prototyper.CreateItem ~= nil then
        prototyper:CreateItem(inst.name)
    else
        local piece = SpawnPrefab(inst.name)
        piece.Transform:SetPosition(builder.Transform:GetWorldPosition())
    end

    inst:Remove()
end

local function MakeBuilder(name)
    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()

        inst:AddTag("CLASSIFIED")

        inst.persists = false
        inst:DoTaskInTime(0, inst.Remove)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        inst.name = name
        inst.OnBuiltFn = BuilderOnBuilt

        return inst
    end

    -- return Prefab(name.."_builder", fn, nil, { name })
    return Prefab(name.."_builder", fn, nil)
end

local JES_CHESSPIECES_NAMES =
{
    ["letter_a"] = true,
    ["letter_b"] = true,
    ["letter_c"] = true,
    ["letter_d"] = true,
    ["letter_e"] = true,
    ["letter_f"] = true,
    ["letter_g"] = true,
    ["letter_h"] = true,
    ["letter_i"] = true,
    ["letter_j"] = true,
    ["letter_k"] = true,
    ["letter_l"] = true,
    ["letter_m"] = true,
    ["letter_n"] = true,
    ["letter_o"] = true,
    ["letter_p"] = true,
    ["letter_q"] = true,
    ["letter_r"] = true,
    ["letter_s"] = true,
    ["letter_t"] = true,
    ["letter_u"] = true,
    ["letter_v"] = true,
    ["letter_w"] = true,
    ["letter_x"] = true,
    ["letter_y"] = true,
    ["letter_z"] = true,

    ["number_0"] = true,
    ["number_1"] = true,
    ["number_2"] = true,
    ["number_3"] = true,
    ["number_4"] = true,
    ["number_5"] = true,
    ["number_6"] = true,
    ["number_7"] = true,
    ["number_8"] = true,
    ["number_9"] = true,
}

for name, _ in pairs(JES_CHESSPIECES_NAMES) do
    local builder_prefab = MakeBuilder("chesspiece_"..name)
    table.insert(JES_CHESSPIECES, builder_prefab)
end

for _, data in ipairs(JES_CHESSPIECES_DATA.JES_CHESSPIECES_DATA) do
    local chesspiece_prefab = JES_CHESSPIECES_TEMPLATE(data.name, data.material, data.loot)
    table.insert(JES_CHESSPIECES, chesspiece_prefab)
end

return unpack(JES_CHESSPIECES)