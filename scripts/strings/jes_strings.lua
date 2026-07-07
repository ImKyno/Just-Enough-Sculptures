STRINGS.JES_STRINGS = {}

local function SetItemsDescribeStrings(item, strings)
    for character, str in pairs(strings) do
        STRINGS.CHARACTERS[string.upper(character)].DESCRIBE[string.upper(item)] = str
    end
end

local CHESSPIECE_NUMBER_0 =
{
    GENERIC      = "A hardy bloom of the mesa.",
    WILLOW       = "Looks too dry to burn well.",
    WOLFGANG     = "Pretty desert flower!",
    WENDY        = "Even harsh places allow fragile things to bloom.",
    WX78         = "ARID FLORAL SPECIMEN DETECTED",
    WICKERBOTTOM = "A flowering plant adapted to arid climates.",
    WOODIE       = "Nice splash of color out here, eh?",
    WAXWELL      = "A rare bit of beauty in the dust.",
    WATHGRITHR   = "A brave blossom thriving beneath the blazing sun!",
    WEBBER       = "It's so tiny and colorful!",
    WINONA       = "Tough little flower.",
    WORTOX       = "A cheerful bloom in a dusty land, hyuyu!",
    WARLY        = "A delicate touch of color from the desert.",
    WORMWOOD     = "Flower Friend likes dry Earth.",
    WALTER       = "Didn't expect flowers way out here.",
    WURT         = "Pretty desert flower, glorp!",
    WANDA        = "Beauty surviving against the odds.",
}

STRINGS.NAMES.CHESSPIECE_NUMBER_0 = "Number Zero Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_NUMBER_0 = "A sculpture of the number zero."
SetItemsDescribeStrings("CHESSPIECE_NUMBER_0", CHESSPIECE_NUMBER_0)