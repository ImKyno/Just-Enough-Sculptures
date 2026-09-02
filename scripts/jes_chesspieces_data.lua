-- Chesspieces are registered in here and loaded in "prefabs/jes_chesspieces.lua"
-- Please do not modify or add new entries in here through your mod.

local WEIGHT_LOW = TUNING.JES_CHESSPIECES_GYMWEIGHT -- 2
local WEIGHT_MED = 3

local JES_CHESSPIECES =
{
    { name = "glommer",            gymweight = WEIGHT_MED, scale = 1.2, offsetx = 20, offsety = 35, offsetbgy = -50 },
    { name = "harp",               gymweight = WEIGHT_MED, scale = 1.3, offsetx = 15, offsety = 40, offsetbgy = -50 },
    { name = "angel",              gymweight = WEIGHT_MED, scale = 1.3, offsetx = 20, offsety = 35, offsetbgy = -50 },
    { name = "pillar",             gymweight = WEIGHT_MED, scale = 1.3, offsetx = 20, offsety = 35, offsetbgy = -50 },
    { name = "comedy",             gymweight = WEIGHT_MED, scale = 1.2, offsetx = 20, offsety = 40, offsetbgy = -50 },
    { name = "tragedy",            gymweight = WEIGHT_MED, scale = 1.2, offsetx = 20, offsety = 40, offsetbgy = -50 },
    { name = "vase",               gymweight = WEIGHT_MED, scale = 1.3, offsetx = 20, offsety = 60, offsetbgy = -70 },
    { name = "pawn2",              gymweight = WEIGHT_MED, scale = 1.3, offsetx = 20, offsety = 40, offsetbgy = -50 },
    { name = "heart",              gymweight = WEIGHT_MED },
    { name = "spike_low",          gymweight = WEIGHT_LOW, scale = 1.8, offsetx = 55,                                nameoverride = "GLASSSPIKE", altprefab = true },
    { name = "spike_med",          gymweight = WEIGHT_MED, scale = 1.3, offsetx = 20, offsety = 50, offsetbgy = -50, nameoverride = "GLASSSPIKE", altprefab = true },
    { name = "spike_big",          gymweight = WEIGHT_MED, scale = 1.2, offsetx = 10, offsety = 30, offsetbgy = -40, nameoverride = "GLASSSPIKE", altprefab = true },
    { name = "castle",             gymweight = WEIGHT_MED, scale = 1.5, offsetx = 30, offsety = 45, offsetbgy = -40, nameoverride = "GLASSBLOCK" },
    { name = "jawsbreaker",        gymweight = WEIGHT_MED },
    { name = "spiderqueen",        gymweight = WEIGHT_MED, scale = 1.2, offsetx = 10, offsety = 30, offsetbgy = -50 },
    { name = "spat",               gymweight = WEIGHT_MED, scale = 1.3, offsetx = 25, offsety = 30, offsetbgy = -50 },
    { name = "critters",           gymweight = WEIGHT_MED, scale = 1.3, offsetx = 10, offsety = 40, offsetbgy = -50 },
    { name = "chester",            gymweight = WEIGHT_MED, scale = 1.3, offsetx = 20, offsety = 30, offsetbgy = -40 },
    { name = "shadowchess",        gymweight = WEIGHT_MED, scale = 1.3, offsetx = 20, offsety = 30, offsetbgy = -10 },

    { name = "letter_a",           gymweight = WEIGHT_LOW },
    { name = "letter_b",           gymweight = WEIGHT_LOW },
    { name = "letter_c",           gymweight = WEIGHT_LOW },
    { name = "letter_d",           gymweight = WEIGHT_LOW },
    { name = "letter_e",           gymweight = WEIGHT_LOW },
    { name = "letter_f",           gymweight = WEIGHT_LOW },
    { name = "letter_g",           gymweight = WEIGHT_LOW },
    { name = "letter_h",           gymweight = WEIGHT_LOW },
    { name = "letter_i",           gymweight = WEIGHT_LOW },
    { name = "letter_j",           gymweight = WEIGHT_LOW },
    { name = "letter_k",           gymweight = WEIGHT_LOW },
    { name = "letter_l",           gymweight = WEIGHT_LOW },
    { name = "letter_m",           gymweight = WEIGHT_LOW },
    { name = "letter_n",           gymweight = WEIGHT_LOW },
    { name = "letter_o",           gymweight = WEIGHT_LOW },
    { name = "letter_p",           gymweight = WEIGHT_LOW },
    { name = "letter_q",           gymweight = WEIGHT_LOW },
    { name = "letter_r",           gymweight = WEIGHT_LOW },
    { name = "letter_s",           gymweight = WEIGHT_LOW },
    { name = "letter_t",           gymweight = WEIGHT_LOW },
    { name = "letter_u",           gymweight = WEIGHT_LOW },
    { name = "letter_v",           gymweight = WEIGHT_LOW },
    { name = "letter_w",           gymweight = WEIGHT_LOW },
    { name = "letter_x",           gymweight = WEIGHT_LOW },
    { name = "letter_y",           gymweight = WEIGHT_LOW },
    { name = "letter_z",           gymweight = WEIGHT_LOW },

    { name = "number_0",           gymweight = WEIGHT_LOW },
    { name = "number_1",           gymweight = WEIGHT_LOW },
    { name = "number_2",           gymweight = WEIGHT_LOW },
    { name = "number_3",           gymweight = WEIGHT_LOW },
    { name = "number_4",           gymweight = WEIGHT_LOW },
    { name = "number_5",           gymweight = WEIGHT_LOW },
    { name = "number_6",           gymweight = WEIGHT_LOW },
    { name = "number_7",           gymweight = WEIGHT_LOW },
    { name = "number_8",           gymweight = WEIGHT_LOW },
    { name = "number_9",           gymweight = WEIGHT_LOW },

    { name = "symbol_ampersand",   gymweight = WEIGHT_LOW },
    { name = "symbol_exclamation", gymweight = WEIGHT_LOW },
    { name = "symbol_hash",        gymweight = WEIGHT_LOW },
    { name = "symbol_money",       gymweight = WEIGHT_LOW },
    { name = "symbol_percent",     gymweight = WEIGHT_LOW },
    { name = "symbol_question",    gymweight = WEIGHT_LOW },
}

local JES_SCRAPBOOK = {}

for _, piece in ipairs(JES_CHESSPIECES) do
    local prefab      = "chesspiece_"..piece.name
    local altname     = "chesspiece_"..piece.name.."_alt"

    JES_SCRAPBOOK[prefab] =
    {
        name          = piece.altprefab and altname or prefab,
        speechname    = piece.nameoverride or nil,
        prefab        = prefab,
        tex           = prefab..".tex",

        type          = "item",
        subcat        = "statue",
        workable      = "HAMMER",

        bank          = "chesspiece",
        build         = "swap_chesspiece_"..piece.name.."_marble",
        anim          = "idle",

        -- Unfortunately we are not consistent enough.
        scale         = piece.scale     or 2,
        animoffsetx   = piece.offsetx   or 70,
        animoffsety   = piece.offsety   or 60,
        animoffsetbgx = piece.offsetbgx or 0,
        animoffsetbgy = piece.offsetbgy or -50,
    }
end

return
{
    JES_CHESSPIECES = JES_CHESSPIECES,
    JES_SCRAPBOOK   = JES_SCRAPBOOK,
}