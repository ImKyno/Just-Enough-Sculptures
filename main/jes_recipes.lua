local _G              = GLOBAL
local TECH            = _G.TECH
local Ingredient      = _G.Ingredient
local RecipeFilter    = require("recipes_filter")

-- Generic function to create chesspiece recipes.
local function AddChesspieceRecipe(name, altname, lost)
    AddRecipe2("chesspiece_"..name.."_builder",
    {
        Ingredient(_G.TECH_INGREDIENT.SCULPTING, 2),
        Ingredient("rocks", 2)
    },
    lost and TECH.LOST or TECH.SCULPTING_ONE,
    {
        nounlock     = true,
        nameoverride = altname and "chesspiece_"..name.."_alt" or "chesspiece_"..name,
        description  = "chesspiece_"..name.."_desc",
        actionstr    = "SCULPTING",
        image        = "chesspiece_"..name..".tex",
    },
    {
        "CRAFTING_STATION"
    })
end

AddChesspieceRecipe("spike_low",   true,  true)
AddChesspieceRecipe("spike_med",   true,  true)
AddChesspieceRecipe("spike_big",   true,  true)
AddChesspieceRecipe("castle",      false, true)
AddChesspieceRecipe("pillar",      false, true)
AddChesspieceRecipe("vase",        false, true)
AddChesspieceRecipe("harp",        false, true)
AddChesspieceRecipe("angel",       false, true)
AddChesspieceRecipe("pawn2",       false, true)
AddChesspieceRecipe("comedy",      false, true)
AddChesspieceRecipe("tragedy",     false, true)
AddChesspieceRecipe("glommer",     false, true)
AddChesspieceRecipe("heart",       false, true)
AddChesspieceRecipe("jawsbreaker", false, true)
AddChesspieceRecipe("chester",     false, true)
AddChesspieceRecipe("critters",    false, true)
AddChesspieceRecipe("spat",        false, true)
AddChesspieceRecipe("spiderqueen", false, true)
AddChesspieceRecipe("shadowchess", false, true)

AddChesspieceRecipe("letter_a")
AddChesspieceRecipe("letter_b")
AddChesspieceRecipe("letter_c")
AddChesspieceRecipe("letter_d")
AddChesspieceRecipe("letter_e")
AddChesspieceRecipe("letter_f")
AddChesspieceRecipe("letter_g")
AddChesspieceRecipe("letter_h")
AddChesspieceRecipe("letter_i")
AddChesspieceRecipe("letter_j")
AddChesspieceRecipe("letter_k")
AddChesspieceRecipe("letter_l")
AddChesspieceRecipe("letter_m")
AddChesspieceRecipe("letter_n")
AddChesspieceRecipe("letter_o")
AddChesspieceRecipe("letter_p")
AddChesspieceRecipe("letter_q")
AddChesspieceRecipe("letter_r")
AddChesspieceRecipe("letter_s")
AddChesspieceRecipe("letter_t")
AddChesspieceRecipe("letter_u")
AddChesspieceRecipe("letter_v")
AddChesspieceRecipe("letter_w")
AddChesspieceRecipe("letter_x")
AddChesspieceRecipe("letter_y")
AddChesspieceRecipe("letter_z")

AddChesspieceRecipe("number_0")
AddChesspieceRecipe("number_1")
AddChesspieceRecipe("number_2")
AddChesspieceRecipe("number_3")
AddChesspieceRecipe("number_4")
AddChesspieceRecipe("number_5")
AddChesspieceRecipe("number_6")
AddChesspieceRecipe("number_7")
AddChesspieceRecipe("number_8")
AddChesspieceRecipe("number_9")

AddChesspieceRecipe("symbol_exclamation")
AddChesspieceRecipe("symbol_question")
AddChesspieceRecipe("symbol_ampersand")
AddChesspieceRecipe("symbol_money")
AddChesspieceRecipe("symbol_percent")
AddChesspieceRecipe("symbol_hash")