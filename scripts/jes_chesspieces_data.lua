local JES_CHESSPIECES_MATERIALS = require("jes_chesspieces_materials")

local JES_CHESSPIECES_LOOKUP =
{
    "letter_a",
    "letter_b",
    "letter_c",
    "letter_d",
    "letter_e",
    "letter_f",
    "letter_g",
    "letter_h",
    "letter_i",
    "letter_j",
    "letter_k",
    "letter_l",
    "letter_m",
    "letter_n",
    "letter_o",
    "letter_p",
    "letter_q",
    "letter_r",
    "letter_s",
    "letter_t",
    "letter_u",
    "letter_v",
    "letter_w",
    "letter_x",
    "letter_y",
    "letter_z",

    "number_0",
    "number_1",
    "number_2",
    "number_3",
    "number_4",
    "number_5",
    "number_6",
    "number_7",
    "number_8",
    "number_9",
}

-- Only chesspieces that are already unlocked at the Potter's Wheel.
local SCULPTING_TECH =
{
    letter_a = true,
    letter_b = true,
    letter_c = true,
    letter_d = true,
    letter_e = true,
    letter_f = true,
    letter_g = true,
    letter_h = true,
    letter_i = true,
    letter_j = true,
    letter_k = true,
    letter_l = true,
    letter_m = true,
    letter_n = true,
    letter_o = true,
    letter_p = true,
    letter_q = true,
    letter_r = true,
    letter_s = true,
    letter_t = true,
    letter_u = true,
    letter_v = true,
    letter_w = true,
    letter_x = true,
    letter_y = true,
    letter_z = true,

    number_0 = true,
    number_1 = true,
    number_2 = true,
    number_3 = true,
    number_4 = true, 
    number_5 = true,
    number_6 = true,
    number_7 = true,
    number_8 = true,
    number_9 = true,
}

local function GetChesspieceTech(name)
    return SCULPTING_TECH[name] and TECH.SCULPTING_ONE or TECH.LOST
end

local JES_CHESSPIECES_MATERIALS_LOOKUP = {}

for material_name, mat in pairs(JES_CHESSPIECES_MATERIALS) do
    local ingredients = {}

    for _, ing in ipairs(mat.ingredients) do
        ingredients[#ingredients + 1] = Ingredient(ing.prefab, ing.value)
    end

    JES_CHESSPIECES_MATERIALS_LOOKUP[material_name] =
    {
        name        = material_name,
        gymweight   = mat.gymweight,
        symbols     = mat.symbols,
        ingredients = ingredients,
    }
end

-- Generate the chesspieces for each material and figure.
local function CreateChesspieces(material_name, piece_list)
    local material = JES_CHESSPIECES_MATERIALS_LOOKUP[material_name]

    if not material then
        return {}
    end

    local result = {}

    for _, name in ipairs(piece_list) do
        result[#result + 1] =
        {
            name        = name,
            material    = material_name,
            loot        = material.loot,
            ingredients = material.ingredients,
            tech        = GetChesspieceTech(name),
        }
    end

    return result
end

local JES_CHESSPIECES_DATA = {}

for material_name in pairs(JES_CHESSPIECES_MATERIALS_LOOKUP) do
    local list = CreateChesspieces(material_name, JES_CHESSPIECES_LOOKUP)

    for _, data in ipairs(list) do
        JES_CHESSPIECES_DATA[#JES_CHESSPIECES_DATA + 1] = data
    end
end

return
{
    JES_CHESSPIECES_LOOKUP = JES_CHESSPIECES_LOOKUP,
    JES_CHESSPIECES_DATA   = JES_CHESSPIECES_DATA,

    GetChesspieceTech      = GetChesspieceTech,
}