local _G              = GLOBAL
local TECH            = _G.TECH
local TECH_INGREDIENT = _G.TECH_INGREDIENT
local Ingredient      = _G.Ingredient
local RecipeFilter    = require("recipes_filter")
local ModAtlas        = "images/inventoryimages/jes_inventoryimages.xml"

-- Generic function to create chesspiece recipes.
local function AddChesspieceRecipe(name)
    AddRecipe2("chesspiece_"..name.."_builder",
    {
        Ingredient(TECH_INGREDIENT.SCULPTING, 2),
        Ingredient("rocks", 2)
    },
    TECH.SCULPTING_ONE,
    {
        nounlock     = true,
        nameoverride = "chesspiece_"..name,
        description  = "chesspiece_"..name,
        actionstr    = "SCULPTING",
        atlas        = ModAtlas,
        image        = "chesspiece_"..name.."_marble.tex", -- Using marble as the default icon.
    },
    {
        "CRAFTING_STATION"
    })
end

AddChesspieceRecipe("number_0")