-- Chesspieces are registered in here and loaded in "prefabs/jes_chesspieces.lua"
-- Please do not modify or add new entries in here through your mod.

local WEIGHT_LOW = TUNING.JES_CHESSPIECES_GYMWEIGHT -- 2
local WEIGHT_MED = 3

local JES_CHESSPIECES =
{
    { name = "glommer",  gymweight = WEIGHT_MED },
    { name = "harp",     gymweight = WEIGHT_MED },
    { name = "angel",    gymweight = WEIGHT_MED },
    { name = "pillar",   gymweight = WEIGHT_MED },
    { name = "comedy",   gymweight = WEIGHT_MED },
    { name = "tragedy",  gymweight = WEIGHT_MED },
    { name = "vase",     gymweight = WEIGHT_MED },
    { name = "pawn2",    gymweight = WEIGHT_MED },

    { name = "letter_a", gymweight = WEIGHT_LOW },
    { name = "letter_b", gymweight = WEIGHT_LOW },
    { name = "letter_c", gymweight = WEIGHT_LOW },
    { name = "letter_d", gymweight = WEIGHT_LOW },
    { name = "letter_e", gymweight = WEIGHT_LOW },
    { name = "letter_f", gymweight = WEIGHT_LOW },
    { name = "letter_g", gymweight = WEIGHT_LOW },
    { name = "letter_h", gymweight = WEIGHT_LOW },
    { name = "letter_i", gymweight = WEIGHT_LOW },
    { name = "letter_j", gymweight = WEIGHT_LOW },
    { name = "letter_k", gymweight = WEIGHT_LOW },
    { name = "letter_l", gymweight = WEIGHT_LOW },
    { name = "letter_m", gymweight = WEIGHT_LOW },
    { name = "letter_n", gymweight = WEIGHT_LOW },
    { name = "letter_o", gymweight = WEIGHT_LOW },
    { name = "letter_p", gymweight = WEIGHT_LOW },
    { name = "letter_q", gymweight = WEIGHT_LOW },
    { name = "letter_r", gymweight = WEIGHT_LOW },
    { name = "letter_s", gymweight = WEIGHT_LOW },
    { name = "letter_t", gymweight = WEIGHT_LOW },
    { name = "letter_u", gymweight = WEIGHT_LOW },
    { name = "letter_v", gymweight = WEIGHT_LOW },
    { name = "letter_w", gymweight = WEIGHT_LOW },
    { name = "letter_x", gymweight = WEIGHT_LOW },
    { name = "letter_y", gymweight = WEIGHT_LOW },
    { name = "letter_z", gymweight = WEIGHT_LOW },

    { name = "number_0", gymweight = WEIGHT_LOW },
    { name = "number_1", gymweight = WEIGHT_LOW },
    { name = "number_2", gymweight = WEIGHT_LOW },
    { name = "number_3", gymweight = WEIGHT_LOW },
    { name = "number_4", gymweight = WEIGHT_LOW },
    { name = "number_5", gymweight = WEIGHT_LOW },
    { name = "number_6", gymweight = WEIGHT_LOW },
    { name = "number_7", gymweight = WEIGHT_LOW },
    { name = "number_8", gymweight = WEIGHT_LOW },
    { name = "number_9", gymweight = WEIGHT_LOW },
}

local JES_SCRAPBOOK = {}

for _, piece in ipairs(JES_CHESSPIECES) do
    local prefab = "chesspiece_"..piece.name

    JES_SCRAPBOOK[prefab] =
    {
        name          = prefab,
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
        animoffsetbgx = piece.offsetbgx or 30,
        animoffsetbgy = piece.offsetbgy or -50,
    }
end

return
{
    JES_CHESSPIECES = JES_CHESSPIECES,
    JES_SCRAPBOOK   = JES_SCRAPBOOK,
}