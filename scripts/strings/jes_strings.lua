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

local CHESSPIECE_GLOMMER =
{
    GENERIC      = "It's that creature, carved in stone.",
    WILLOW       = "Boring. I'd rather see the real one on fire.",
    WOLFGANG     = "Tiny fuzzy friend becomes mighty statue!",
    WENDY        = "Even in stone, it seems peacefully asleep.",
    WX78         = "INSECT PRESERVED IN MINERAL FORM",
    WICKERBOTTOM = "An admirable sculpture of the elusive full moon creature.",
    WOODIE       = "Looks just like the little fella, eh?",
    WAXWELL      = "A surprisingly flattering likeness.",
    WATHGRITHR   = "The gentle winged beast immortalized in stone!",
    WEBBER       = "Hi! Oh... it's just a statue.",
    WINONA       = "Pretty nice craftsmanship, if you ask me.",
    WORTOX       = "No soul to frolic with, only cold stone.",
    WARLY        = "A delightful subject, though not particularly appetizing.",
    WORMWOOD     = "Stone Friend",
    WALTER       = "One of the friendliest creatures around.",
    WURT         = "Bug friend statue!",
    WANDA        = "Time has stopped for this creature forever.",
}

STRINGS.NAMES.CHESSPIECE_GLOMMER = "Glommer Figure"
STRINGS.NAMES.CHESSPIECE_GLOMMER_SKETCH = "Glommer Figure Sketch"
STRINGS.RECIPE_DESC.CHESSPIECE_GLOMMER_DESC = "Bzzort. Zzort."
SetItemsDescribeStrings("CHESSPIECE_GLOMMER", CHESSPIECE_GLOMMER)

local CHESSPIECE_HARP =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_HARP = "Harp Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_HARP_DESC = "Sing along in harmony."
SetItemsDescribeStrings("CHESSPIECE_HARP", CHESSPIECE_HARP)

local CHESSPIECE_ANGEL =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_ANGEL = "Angel Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_ANGEL_DESC = "A fallen angel looking for a way home."
SetItemsDescribeStrings("CHESSPIECE_ANGEL", CHESSPIECE_ANGEL)

local CHESSPIECE_PILLAR =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_PILLAR = "Carved Pillar"
STRINGS.RECIPE_DESC.CHESSPIECE_PILLAR_DESC = "Remains of a fallen realm."
SetItemsDescribeStrings("CHESSPIECE_PILLAR", CHESSPIECE_PILLAR)

local CHESSPIECE_COMEDY =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_COMEDY = "Comedy Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_COMEDY_DESC = "Beneath the smiling mask, there is emptiness... and shame."
SetItemsDescribeStrings("CHESSPIECE_COMEDY", CHESSPIECE_COMEDY)

local CHESSPIECE_TRAGEDY =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_TRAGEDY = "Tragedy Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_TRAGEDY_DESC = "Nothing remains... everything crumbles."
SetItemsDescribeStrings("CHESSPIECE_TRAGEDY", CHESSPIECE_TRAGEDY)

local CHESSPIECE_VASE =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_VASE = "Carved Vase"
STRINGS.RECIPE_DESC.CHESSPIECE_VASE_DESC = "A sculpture of an ornamental vase."
SetItemsDescribeStrings("CHESSPIECE_VASE", CHESSPIECE_VASE)

local CHESSPIECE_PAWN2 =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_PAWN2 = "\"The Pawn\" Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_PAWN2_DESC = "The weakeast piece in the board can turn into the most powerful one."
SetItemsDescribeStrings("CHESSPIECE_PAWN2", CHESSPIECE_PAWN2)

local CHESSPIECE_HEART =
{
    GENERIC      = "PLACEHOLDER",
    WILLOW       = "PLACEHOLDER",
    WOLFGANG     = "PLACEHOLDER",
    WENDY        = "PLACEHOLDER",
    WX78         = "PLACEHOLDER",
    WICKERBOTTOM = "PLACEHOLDER",
    WOODIE       = "PLACEHOLDER",
    WAXWELL      = "PLACEHOLDER",
    WATHGRITHR   = "PLACEHOLDER",
    WEBBER       = "PLACEHOLDER",
    WINONA       = "PLACEHOLDER",
    WORTOX       = "PLACEHOLDER",
    WARLY        = "PLACEHOLDER",
    WORMWOOD     = "PLACEHOLDER",
    WALTER       = "PLACEHOLDER",
    WURT         = "PLACEHOLDER",
    WANDA        = "PLACEHOLDER",
}

STRINGS.NAMES.CHESSPIECE_HEART = "Heart Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_HEART_DESC = "Take heart and do not relent!"
SetItemsDescribeStrings("CHESSPIECE_HEART", CHESSPIECE_HEART)