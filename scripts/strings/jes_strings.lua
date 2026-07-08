STRINGS.JES_STRINGS = {}

local function SetItemsDescribeStrings(item, strings)
    for character, str in pairs(strings) do
        STRINGS.CHARACTERS[string.upper(character)].DESCRIBE[string.upper(item)] = str
    end
end

local CHESSPIECE_NUMBER =
{
    GENERIC      = "A statue of a numeral.",
    WILLOW       = "A rock shaped like a number.",
    WOLFGANG     = "Strong stone number!",
    WENDY        = "A symbol carved to outlast us.",
    WX78         = "NUMERICAL SYMBOL DETECTED. COMPUTING...",
    WICKERBOTTOM = "A sculpted numeral.",
    WOODIE       = "It's a carved number.",
    WAXWELL      = "A numerical monument.",
    WATHGRITHR   = "A worthy monument to numbers!",
    WEBBER       = "It's a giant number!",
    WINONA       = "Fine stonework.",
    WORTOX       = "A number set in stone!",
    WARLY        = "Simple, yet elegant.",
    WORMWOOD     = "Number Stone",
    WALTER       = "It's a statue of a number.",
    WURT         = "Me knows that number, florp!",
    WANDA        = "Even numbers can stand the test of time.",
}

local CHESSPIECE_NUMBERS =
{
    [0] = "Zero",  [1] = "One",
    [2] = "Two",   [3] = "Three",
    [4] = "Four",  [5] = "Five",
    [6] = "Six",   [7] = "Seven",
    [8] = "Eight", [9] = "Nine",
}

for num, name in pairs(CHESSPIECE_NUMBERS) do
    local prefab = "CHESSPIECE_NUMBER_"..num

    STRINGS.NAMES[prefab] = "Number "..name.." Figure"
    STRINGS.RECIPE_DESC[prefab.."_DESC"] = "A sculpture of the number "..string.lower(name).."."
    SetItemsDescribeStrings(prefab, CHESSPIECE_NUMBER)
end

local CHESSPIECE_LETTER =
{
    GENERIC      = "A statue of a letter.",
    WILLOW       = "A rock shaped like a letter.",
    WOLFGANG     = "Strong stone letter!",
    WENDY        = "Words fade, but stone remains.",
    WX78         = "ALPHABETIC SYMBOL DETECTED. COMPUTING...",
    WICKERBOTTOM = "A sculpted letter of the alphabet.",
    WOODIE       = "It's a carved letter.",
    WAXWELL      = "A refined work of typography.",
    WATHGRITHR   = "A rune of another age!",
    WEBBER       = "It's a giant letter!",
    WINONA       = "That's some clean carving.",
    WORTOX       = "A letter carved forever!",
    WARLY        = "A tasteful inscription.",
    WORMWOOD     = "Letter Stone",
    WALTER       = "Looks like a letter to me.",
    WURT         = "Is letter. Me thinks, florp.",
    WANDA        = "A symbol preserved through time.",
}

local CHESSPIECE_LETTERS =
{
    "A", "B",
    "C", "D",
    "E", "F",
    "G", "H",
    "I", "J",
    "K", "L",
    "M", "N",
    "O", "P",
    "Q", "R",
    "S", "T",
    "U", "V",
    "W", "X",
    "Y", "Z",
}

for _, letter in ipairs(CHESSPIECE_LETTERS) do
    local prefab = "CHESSPIECE_LETTER_"..letter

    STRINGS.NAMES[prefab] = "Letter "..letter.." Figure"
    STRINGS.RECIPE_DESC[prefab.."_DESC"] = "A sculpture of the letter "..letter.."."
    SetItemsDescribeStrings(prefab, CHESSPIECE_LETTER)
end