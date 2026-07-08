local _G              = GLOBAL
local TECH            = _G.TECH
local TECH_INGREDIENT = _G.TECH_INGREDIENT
local Ingredient      = _G.Ingredient
local RecipeFilter    = require("recipes_filter")
local ModAtlas        = "images/inventoryimages/jes_inventoryimages.xml"

-- Generic function to create chesspiece recipes.
local function AddChesspieceRecipe(name, lost)
    AddRecipe2("chesspiece_"..name.."_builder",
    {
        Ingredient(TECH_INGREDIENT.SCULPTING, 2),
        Ingredient("rocks", 2)
    },
    lost and TECH.LOST or TECH.SCULPTING_ONE,
    {
        nounlock     = true,
        nameoverride = "chesspiece_"..name,
        description  = "chesspiece_"..name.."_desc",
        actionstr    = "SCULPTING",
        atlas        = ModAtlas,
        image        = "chesspiece_"..name..".tex",
    },
    {
        "CRAFTING_STATION"
    })
end

AddChesspieceRecipe("glommer", true)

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

-- Generic function to create character exclusive chesspiece recipes.
local function AddChesspieceCharacterRecipe(name, tag)
    AddCharacterRecipe("chesspiece_"..name.."_builder",
    {
        Ingredient(TECH_INGREDIENT.SCULPTING, 2),
        Ingredient("rocks", 2)
    },
    TECH.SCULPTING_ONE,
    {
        builder_tag  = tag,
        station_tag  = "sculpting_station",
        force_hint   = true,
        nounlock     = true,
        nameoverride = "chesspiece_"..name,
        description  = "chesspiece_"..name.."_desc",
        actionstr    = "SCULPTING",
        atlas        = ModAtlas,
        image        = "chesspiece_"..name..".tex",
    },
    {
        string.upper(name), "CRAFTING_STATION"
    })
end

AddChesspieceCharacterRecipe("wolfgang", "strongman")
AddChesspieceCharacterRecipe("wendy",    "ghostlyfriend")