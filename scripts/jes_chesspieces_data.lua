-- Chesspieces are registered in here and loaded in "prefabs/jes_chesspieces.lua"
-- Please do not modify or add new entries in here through your mod.

local WEIGHT = TUNING.JES_CHESSPIECES_GYMWEIGHT

local JES_CHESSPIECES =
{
    -- Alphabet Figures.
    { name = "letter_a", gymweight = WEIGHT },
    { name = "letter_b", gymweight = WEIGHT },
    { name = "letter_c", gymweight = WEIGHT },
    { name = "letter_d", gymweight = WEIGHT },
    { name = "letter_e", gymweight = WEIGHT },
    { name = "letter_f", gymweight = WEIGHT },
    { name = "letter_g", gymweight = WEIGHT },
    { name = "letter_h", gymweight = WEIGHT },
    { name = "letter_i", gymweight = WEIGHT },
    { name = "letter_j", gymweight = WEIGHT },
    { name = "letter_k", gymweight = WEIGHT },
    { name = "letter_l", gymweight = WEIGHT },
    { name = "letter_m", gymweight = WEIGHT },
    { name = "letter_n", gymweight = WEIGHT },
    { name = "letter_o", gymweight = WEIGHT },
    { name = "letter_p", gymweight = WEIGHT },
    { name = "letter_q", gymweight = WEIGHT },
    { name = "letter_r", gymweight = WEIGHT },
    { name = "letter_s", gymweight = WEIGHT },
    { name = "letter_t", gymweight = WEIGHT },
    { name = "letter_u", gymweight = WEIGHT },
    { name = "letter_v", gymweight = WEIGHT },
    { name = "letter_w", gymweight = WEIGHT },
    { name = "letter_x", gymweight = WEIGHT },
    { name = "letter_y", gymweight = WEIGHT },
    { name = "letter_z", gymweight = WEIGHT },

    -- Numeric Figures.
    { name = "number_0", gymweight = WEIGHT },
    { name = "number_1", gymweight = WEIGHT },
    { name = "number_2", gymweight = WEIGHT },
    { name = "number_3", gymweight = WEIGHT },
    { name = "number_4", gymweight = WEIGHT },
    { name = "number_5", gymweight = WEIGHT },
    { name = "number_6", gymweight = WEIGHT },
    { name = "number_7", gymweight = WEIGHT },
    { name = "number_8", gymweight = WEIGHT },
    { name = "number_9", gymweight = WEIGHT },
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