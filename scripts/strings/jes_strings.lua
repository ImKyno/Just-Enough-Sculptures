--[[
-- TEMPLATE
local CHESSPIECE_TEMPLATE =
{
    GENERIC      =
    WILLOW       =
    WOLFGANG     =
    WENDY        =
    WX78         =
    WICKERBOTTOM =
    WOODIE       =
    WAXWELL      =
    WATHGRITHR   =
    WEBBER       =
    WINONA       =
    WORTOX       =
    WARLY        =
    WORMWOOD     =
    WURT         =
    WALTER       =
    WANDA        =
}

STRINGS.NAMES.CHESSPIECE_TEMPLATE = "TEMPLATE NAME"
STRINGS.RECIPE_DESC.CHESSPIECE_TEMPLATE_DESC = "TEMPLATE DESCRIPTION"
SetItemsDescribeStrings("CHESSPIECE_TEMPLATE", CHESSPIECE_TEMPLATE)
]]--

STRINGS.JES_STRINGS = {}

local function SetItemsDescribeStrings(item, strings)
    for character, str in pairs(strings) do
        STRINGS.CHARACTERS[string.upper(character)].DESCRIBE[string.upper(item)] = str
    end
end

local function SetItemsDescribeMultiStrings(item, ...)
    local descriptions = { ... }

    for _, data in ipairs(descriptions) do
        local strings = data.strings
        local key = data.key

        for character, str in pairs(strings) do
            local character_strings = STRINGS.CHARACTERS[string.upper(character)]

            character_strings.DESCRIBE[string.upper(item)] = character_strings.DESCRIBE[string.upper(item)] or {}
            character_strings.DESCRIBE[string.upper(item)][key] = str
        end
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
    WURT         = "Me knows that number, florp!",
    WALTER       = "It's a statue of a number.",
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
    WURT         = "Is letter. Me thinks, florp.",
    WALTER       = "Looks like a letter to me.",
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

local CHESSPIECE_SYMBOL =
{
    GENERIC      = "A statue of a symbol.",
    WILLOW       = "A rock shaped like a symbol.",
    WOLFGANG     = "Strong stone symbol!",
    WENDY        = "Words fade, but stone remains.",
    WX78         = "SYMBOL DETECTED. COMPUTING...",
    WICKERBOTTOM = "A sculpted symbol",
    WOODIE       = "It's a carved symbol.",
    WAXWELL      = "A refined work of typography.",
    WATHGRITHR   = "A rune of another age!",
    WEBBER       = "It's a giant symbol!",
    WINONA       = "That's some clean carving.",
    WORTOX       = "A symbol carved forever!",
    WARLY        = "A tasteful inscription.",
    WORMWOOD     = "Weird Stone",
    WURT         = "Strange rock, florp.",
    WALTER       = "Looks like an ordinary symbol to me.",
    WANDA        = "A curious symbol set forever in stone.",
}

local CHESSPIECE_SYMBOLS =
{
    { prefab = "EXCLAMATION", name = "Exclamation Mark" },
    { prefab = "QUESTION",    name = "Question Mark"    },
    { prefab = "AMPERSAND",   name = "Ampersand"   },
    { prefab = "HASH",        name = "Hash"        },
    { prefab = "PERCENT",     name = "Percentage"  },
    { prefab = "MONEY",       name = "Money"       },
}

for _, symbol in ipairs(CHESSPIECE_SYMBOLS) do
    local prefab = "CHESSPIECE_SYMBOL_"..symbol.prefab

    STRINGS.NAMES[prefab] = symbol.name.." Figure"
    STRINGS.RECIPE_DESC[prefab.."_DESC"] = "A sculpture of the "..symbol.name.." symbol."
    SetItemsDescribeStrings(prefab, CHESSPIECE_SYMBOL)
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
    WURT         = "Bug friend statue!",
    WALTER       = "One of the friendliest creatures around.",
    WANDA        = "Time has stopped for this creature forever.",
}

STRINGS.NAMES.CHESSPIECE_GLOMMER = "Glommer Figure"
STRINGS.NAMES.CHESSPIECE_GLOMMER_SKETCH = "Glommer Figure Sketch"
STRINGS.RECIPE_DESC.CHESSPIECE_GLOMMER_DESC = "Bzzort. Zzort."
SetItemsDescribeStrings("CHESSPIECE_GLOMMER", CHESSPIECE_GLOMMER)

local CHESSPIECE_HARP =
{
    GENERIC      = "Don't lose your head, or you'll end up looking like this statue.",
    WILLOW       = "I think it'd look better with some fire on it.",
    WOLFGANG     = "Where's puny statue's head?",
    WENDY        = "The harp soothes my sorrow.",
    WX78         = "HEAD MODULE MISSING",
    WICKERBOTTOM = "A shame such statue to be in this broken state.",
    WOODIE       = "Little angel lost its mind, eh?",
    WAXWELL      = "I never ended up liked these ones.",
    WATHGRITHR   = "Tragic end for the bard.",
    WEBBER       = "Who took its head?",
    WINONA       = "Fancy yet incomplete.",
    WORTOX       = "Little cherub lost its marbles.",
    WARLY        = "Poor angel has seen better days.",
    WORMWOOD     = "Head Gone?",
    WURT         = "It wasn't me, glurgh!",
    WALTER       = "I wonder if i can earn the \"find the lost head\" badge with this one.",
    WANDA        = "Looks broken in every timeline.",
}

STRINGS.NAMES.CHESSPIECE_HARP = "Harp Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_HARP_DESC = "Sing along in harmony."
SetItemsDescribeStrings("CHESSPIECE_HARP", CHESSPIECE_HARP)

local CHESSPIECE_ANGEL =
{
    GENERIC      = "The head was missing for a reason.",
    WILLOW       = "Ha! WX-78, is this your cousin turned into stone?",
    WOLFGANG     = "Puny statue has its puny head back.",
    WENDY        = "The cold stare of death is relatable. ",
    WX78         = "RESEMBLANCE NOT FOUND, LIE DETECTED",
    WICKERBOTTOM = "A perfectly preserved piece is a rare find.",
    WOODIE       = "Has a head, but still looks mindless, eh?",
    WAXWELL      = "This doesn't look any better...",
    WATHGRITHR   = "Mighty bard survived!",
    WEBBER       = "We found its head!",
    WINONA       = "Fancy and pricey.",
    WORTOX       = "I prefer panflute music anyways.",
    WARLY        = "Ready for some sweet music now.",
    WORMWOOD     = "Head Back!",
    WURT         = "It's complete!",
    WALTER       = "Look Woby! We did it! That badge is ours!",
    WANDA        = "Huh... So I'm on that timeline where this one isn't broken.",
}

STRINGS.NAMES.CHESSPIECE_ANGEL = "Angel Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_ANGEL_DESC = "A fallen angel looking for a way home."
SetItemsDescribeStrings("CHESSPIECE_ANGEL", CHESSPIECE_ANGEL)

local CHESSPIECE_PILLAR =
{
    GENERIC      = "Pillar me impressed, it turned out great.",
    WILLOW       = "It needs some burn marks to be perfect.",
    WOLFGANG     = "Mighty pillar, but Wolfgang is mightier.",
    WENDY        = "Broken and shattered, reminds me of life itself.",
    WX78         = "BROKEN, GOOD",
    WICKERBOTTOM = "Roman empire's heritage in modern sculpture.",
    WOODIE       = "Strong and sturdy, and tree looking.",
    WAXWELL      = "I don't recall making these ones.",
    WATHGRITHR   = "A surviving piece from Pompei.",
    WEBBER       = "Can we make a castle with it?",
    WINONA       = "Maxy had a keen eye for these fancy things.",
    WORTOX       = "These columns hide a tragic backstory.",
    WARLY        = "A restaurant would look marvelous with some of these.",
    WORMWOOD     = "Strong Rock",
    WURT         = "Old rock, florp.",
    WALTER       = "A museum back at my hometown had some of these.",
    WANDA        = "Glad I got to see these pillars before they got destroyed.",
}

STRINGS.NAMES.CHESSPIECE_PILLAR = "Carved Pillar"
STRINGS.RECIPE_DESC.CHESSPIECE_PILLAR_DESC = "Remains of a fallen realm."
SetItemsDescribeStrings("CHESSPIECE_PILLAR", CHESSPIECE_PILLAR)

local CHESSPIECE_COMEDY =
{
    GENERIC      = "To laugh or not to laugh... is that a question?",
    WILLOW       = "Terrifyingly funny, like a wildfire.",
    WOLFGANG     = "Smiley statue is scary!",
    WENDY        = "One seeks to find the funny side of existence.",
    WX78         = "WHAT'S SO FUNNY?",
    WICKERBOTTOM = "A well preserved sculpture of Thalia. The muse of comedy.",
    WOODIE       = "I got a bad feeling about this lady, eh?",
    WAXWELL      = "Everything reminds me of her.",
    WATHGRITHR   = "Comedy carved in stone.",
    WEBBER       = "We wonder how funny was the joke.",
    WINONA       = "Sigh... Good to know one of us is laughing at least.",
    WORTOX       = "I pretty sure I could make her laugh.",
    WARLY        = "A beautiful muse statue. Fit for a queen.",
    WORMWOOD     = "Funny Lady",
    WURT         = "She is funny, flort.",
    WALTER       = "I wonder if she could help me get my \"crack a joke\" badge.",
    WANDA        = "I swear in other timeline this one was crying.",
}

STRINGS.NAMES.CHESSPIECE_COMEDY = "Comedy Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_COMEDY_DESC = "Beneath the smiling mask, there is emptiness... and shame."
SetItemsDescribeStrings("CHESSPIECE_COMEDY", CHESSPIECE_COMEDY)

local CHESSPIECE_TRAGEDY =
{
    GENERIC      = "The tragedy side of theater.",
    WILLOW       = "Such a drama queen.",
    WOLFGANG     = "Wolfgang feels sad looking at statue.",
    WENDY        = "Good to know I'm not the only sad one around here.",
    WX78         = "HA! NOW THIS IS FUNNY!",
    WICKERBOTTOM = "A surprisingly preserved sculpture of Melpomene. The muse of tragedy.",
    WOODIE       = "Lucy, it's not what it looks like! I'm just helping her to stop crying!",
    WAXWELL      = "This one resonates with my loss.",
    WATHGRITHR   = "Tragedy immortalized in stone.",
    WEBBER       = "Why are you crying lady?",
    WINONA       = "I related to her.",
    WORTOX       = "Don't look at me, it wasn't my fault.",
    WARLY        = "Even a queen is allowed to shed a tear.",
    WORMWOOD     = "Sad Lady",
    WURT         = "Awww... Sad! *sob*",
    WALTER       = "I guess the joke wasn't that funny, Woby.",
    WANDA        = "I swear in other timeline this one was laughing.",
}

STRINGS.NAMES.CHESSPIECE_TRAGEDY = "Tragedy Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_TRAGEDY_DESC = "Nothing remains... everything crumbles."
SetItemsDescribeStrings("CHESSPIECE_TRAGEDY", CHESSPIECE_TRAGEDY)

local CHESSPIECE_VASE =
{
    GENERIC      = "Looks sturdy yet fragile at the same time.",
    WILLOW       = "I wanna break it and burn it.",
    WOLFGANG     = "Strong, like wolfgang.",
    WENDY        = "A strong carcass to bottle up my emotions.",
    WX78         = "LEMME SMASH",
    WICKERBOTTOM = "Fascinating how a delicate piece can come from such a strong material.",
    WOODIE       = "Lucy had a few of those laying around the cabin.",
    WAXWELL      = "A rose bouquet could fit perfectly in here.",
    WATHGRITHR   = "Hopefully this basin can resist my singing.",
    WEBBER       = "We promise not to get close to it.",
    WINONA       = "They make statues out of everything nowdays.",
    WORTOX       = "I must resist the urge to break it.",
    WARLY        = "Versatile, could be filled with plants or soup.",
    WORMWOOD     = "Bowl?",
    WURT         = "Fancy bowl.",
    WALTER       = "Someone earned the pottery badge with this.",
    WANDA        = "How many times will i see it break into pieces?",
}

STRINGS.NAMES.CHESSPIECE_VASE = "Carved Vase"
STRINGS.RECIPE_DESC.CHESSPIECE_VASE_DESC = "A sculpture of an ornamental vase."
SetItemsDescribeStrings("CHESSPIECE_VASE", CHESSPIECE_VASE)

local CHESSPIECE_PAWN2 =
{
    GENERIC      = "Get pawned.",
    WILLOW       = "With a fire on top would look better.",
    WOLFGANG     = "Puniest piece in chess.",
    WENDY        = "We are nothing but pawns in the chess of life.",
    WX78         = "CARVED STRUCTURE IDENTIFIED AS PAWN",
    WICKERBOTTOM = "With the right moves, any pawn can become royalty.",
    WOODIE       = "I could totally carve this in wood.",
    WAXWELL      = "Fitting.",
    WATHGRITHR   = "Admirable duty of pawns, their sacrifice on the board won't go unnoticed.",
    WEBBER       = "This statue has a funny hat.",
    WINONA       = "So that's how she sees us?",
    WORTOX       = "They are easily disposable. Hyuyu!",
    WARLY        = "Pawns are the backbone of any civilization.",
    WORMWOOD     = "Nice Hat!",
    WURT         = "Funny looking statue, florp.",
    WALTER       = "Whoever made this, was a big fan of chess.",
    WANDA        = "Stopped caring about chess a long time ago.",
}

STRINGS.NAMES.CHESSPIECE_PAWN2 = "\"The Pawn\" Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_PAWN2_DESC = "The weakest piece on the board can become the most powerful one."
SetItemsDescribeStrings("CHESSPIECE_PAWN2", CHESSPIECE_PAWN2)

local CHESSPIECE_HEART =
{
    GENERIC      = "I heart you! That's how the phrase goes, right?",
    WILLOW       = "Make it fiery and we got a deal.",
    WOLFGANG     = "I got one of those, strong and mighty.",
    WENDY        = "Mine was shattered by the time Abigail was gone.",
    WX78         = "FLESHLINGS NEED THOSE, NOT ME ANYMORE",
    WICKERBOTTOM = "There's no solid origin of this shape, but has become a staple at this point.",
    WOODIE       = "I used to carve those on trees with Lucy.",
    WAXWELL      = "Mine's been stone cold for so long.",
    WATHGRITHR   = "The power of love is strong.",
    WEBBER       = "Hey! we know how to weave that shape with silk!",
    WINONA       = "Maxwell lacks one.",
    WORTOX       = "Immortalized love carved in stone.",
    WARLY        = "The secret to every recipe, is love.",
    WORMWOOD     = "Love Rock",
    WALTER       = "Carving this was a work of love.",
    WURT         = "I love the love shaped statue!",
    WANDA        = "I got no time for sentimentalities.",
}

STRINGS.NAMES.CHESSPIECE_HEART = "Heart Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_HEART_DESC = "Take heart and do not relent!"
SetItemsDescribeStrings("CHESSPIECE_HEART", CHESSPIECE_HEART)

STRINGS.NAMES.CHESSPIECE_SPIKE_LOW = "Carved Spike"
STRINGS.NAMES.CHESSPIECE_SPIKE_LOW_ALT = "Carved Spike (Short)"
STRINGS.RECIPE_DESC.CHESSPIECE_SPIKE_LOW_DESC = "A spiky situation."

STRINGS.NAMES.CHESSPIECE_SPIKE_MED = "Carved Spike"
STRINGS.NAMES.CHESSPIECE_SPIKE_MED_ALT = "Carved Spike (Medium)"
STRINGS.RECIPE_DESC.CHESSPIECE_SPIKE_MED_DESC = "Careful to not get pierced."

STRINGS.NAMES.CHESSPIECE_SPIKE_BIG = "Carved Spike"
STRINGS.NAMES.CHESSPIECE_SPIKE_BIG_ALT = "Carved Spike (Tall)"
STRINGS.RECIPE_DESC.CHESSPIECE_SPIKE_BIG_DESC = "A big spike to pierce the skies."

STRINGS.NAMES.CHESSPIECE_CASTLE = "Carved Castle"
STRINGS.RECIPE_DESC.CHESSPIECE_CASTLE_DESC = "A castle fit for a king."

local CHESSPIECE_JAWSBREAKER =
{
    GENERIC      = "What a cool shark.",
    WILLOW       = "At least this stupid shark won't bite me.",
    WOLFGANG     = "Is mighty shark!",
    WENDY        = "If only he could bite my heart one more time.",
    WX78         = "HE IS NOTHING MORE THAN A HUSK. A PEDESTAL FOR WHAT HIS END",
    WICKERBOTTOM = "A sculpture of the famous candy that could break your teeth.",
    WOODIE       = "He does have a nice jaw, eh?",
    WAXWELL      = "Foul creature. At last, you're trapped now.",
    WATHGRITHR   = "The leviathan's now contained!",
    WEBBER       = "Hey! It looks like that shark!",
    WINONA       = "Nailed it.",
    WORTOX       = "I told him to not mess with me. Hyuyu!",
    WARLY        = "He won't be eating anytime soon.",
    WORMWOOD     = "Chomper!",
    WALTER       = "Breaker of jaws.",
    WURT         = "Glurp... looks less scaring now.",
    WANDA        = "I'm a sucker for this guy.",
}

STRINGS.NAMES.CHESSPIECE_JAWSBREAKER = "Jawsbreaker Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_JAWSBREAKER_DESC = "CHOMP! CHOMP! CHOMP!"
SetItemsDescribeStrings("CHESSPIECE_JAWSBREAKER", CHESSPIECE_JAWSBREAKER)

local CHESSPIECE_SPIDERQUEEN =
{
    GENERIC      = "Statue fit for a queen.",
    WILLOW       = "Ew! Burnt it!",
    WOLFGANG     = "Wolfgang won't get close to it.",
    WENDY        = "Royalty immortalized in stone.",
    WX78         = "DOWN WITH THE QUEEN",
    WICKERBOTTOM = "Oh dear, even as a statue it imposes fright.",
    WOODIE       = "Good thing we squished her, am I right Lucy?",
    WAXWELL      = "At least she's not spreading spiders everywhere anymore.",
    WATHGRITHR   = "Her reign of terror has come to an end.",
    WEBBER       = "She was being mean to us!",
    WINONA       = "I can only deal with one kind of queen at a time. Glad this one was squished.",
    WORTOX       = "Royalty got squished.",
    WARLY        = "My kitchen is pest free once again.",
    WORMWOOD     = "Leggy bug No More",
    WURT         = "She queen of rocks now, florp.",
    WALTER       = "Good thing I always carry my bug spray.",
    WANDA        = "Queen or not, your time here has ended.",
}

STRINGS.NAMES.CHESSPIECE_SPIDERQUEEN = "Spider Queen Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_SPIDERQUEEN_DESC = "Her reign of terror has come to an end."
SetItemsDescribeStrings("CHESSPIECE_SPIDERQUEEN", CHESSPIECE_SPIDERQUEEN)

local CHESSPIECE_SPAT =
{
    GENERIC      = "Snot a threat anymore.",
    WILLOW       = "Yuck... it's oozing everywhere.",
    WOLFGANG     = "Puny sheep didn't stand a chance.",
    WENDY        = "It's life dripped away in the most disgusting way.",
    WX78         = "FILTHY CREATURE",
    WICKERBOTTOM = "Astonishing technique of making a solid object look slimy.",
    WOODIE       = "We barely got out from that sticky situation, eh?",
    WAXWELL      = "Beyond foul.",
    WATHGRITHR   = "This nasty creature won't pester us again.",
    WEBBER       = "Icky and sticky.",
    WINONA       = "This big guy won't get its slimy nose on my machines anymore.",
    WORTOX       = "The snot is part of its personality.",
    WARLY        = "Mon Dieu, that was a rowdy lamb.",
    WORMWOOD     = "Runny Nose Statue",
    WURT         = "BAAAAH! Rock, florp.",
    WALTER       = "Even the statue needs a tissue!",
    WANDA        = "Next time, keep the phlegm to yourself.",
}

STRINGS.NAMES.CHESSPIECE_SPAT = "Ewecus Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_SPAT_DESC = "Snot around and stone out!"
SetItemsDescribeStrings("CHESSPIECE_SPAT", CHESSPIECE_SPAT)

local CHESSPIECE_CRITTERS =
{
    GENERIC      = "Such clever animals, I'm sure they like each other.",
    WILLOW       = "I like the fire breathing one.",
    WOLFGANG     = "Mighty rock with fuzzy pets!",
    WENDY        = "This world need strong families, so no burden will separate them.",
    WX78         = "ERROR: CUTENESS OVERLOAD",
    WICKERBOTTOM = "Awww, aren't you a cute bunch.",
    WOODIE       = "Band of buddies, you all doing good there, eh?",
    WAXWELL      = "Wait, I didn't know they are that many.",
    WATHGRITHR   = "A crowd worth of my stage!",
    WEBBER       = "We like them, makes us feel better.",
    WINONA       = "That's a bunch of little fellas.",
    WORTOX       = "Fuzzy companions sticked together. Hyuyu!",
    WARLY        = "Cooking for such pet party would be magnificent!",
    WORMWOOD     = "Lots Of Friends!",
    WURT         = "Only my fish friend is missing there, florp.",
    WALTER       = "Look, Woby! Your friends are there!",
    WANDA        = "Capturing all these little creatures in one place must be time consuming.",
}

STRINGS.NAMES.CHESSPIECE_CRITTERS = "Critters Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_CRITTERS_DESC = "Whenever you need a hug, they will be there for you."
SetItemsDescribeStrings("CHESSPIECE_CRITTERS", CHESSPIECE_CRITTERS)

local CHESSPIECE_CHESTER =
{
    GENERIC      = "My little buddy, carved in stone.",
    WILLOW       = "At least it won't get in the way of my fire.",
    WOLFGANG     = "Chester is mighty friend!",
    WENDY        = "Even stone cannot erase a cherished companion.",
    WX78         = "EXTERNAL STORAGE DRIVE IMMORTALIZED IN STONE",
    WICKERBOTTOM = "A remarkably faithful sculpture of a beloved companion.",
    WOODIE       = "That's our little buddy, eh?",
    WAXWELL      = "Even in stone, he remains surprisingly endearing.",
    WATHGRITHR   = "A loyal companion immortalized in stone!",
    WEBBER       = "It's our little walking chest!",
    WINONA       = "Now that's a good-looking little fella.",
    WORTOX       = "A boxy buddy carved in stone! Hyuyu!",
    WARLY        = "A charming likeness of an even more charming companion.",
    WORMWOOD     = "Stone Buddy",
    WURT         = "Friend that carries stuff!",
    WALTER       = "Look, Woby! It's Chester!",
    WANDA        = "Some friends are worth remembering through every timeline.",
}

STRINGS.NAMES.CHESSPIECE_CHESTER = "Chester Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_CHESTER_DESC = "The survivor's best friend!"
SetItemsDescribeStrings("CHESSPIECE_CHESTER", CHESSPIECE_CHESTER)

local CHESSPIECE_SHADOWCHESS =
{
    GENERIC      = "Three figures from a game best left unfinished.",
    WILLOW       = "They look like they'd burn nicely.",
    WOLFGANG     = "Three spooky chess pieces! Wolfgang not afraid!",
    WENDY        = "Three shadows trapped in an eternal game.",
    WX78         = "HOSTILE SHADOW ENTITIES IMMORTALIZED IN STONE",
    WICKERBOTTOM = "A curious trio of supernatural chess pieces.",
    WOODIE       = "Three creepy pieces, eh? Don't much like the look of 'em.",
    WAXWELL      = "I know those shadows all too well.",
    WATHGRITHR   = "Three mighty foes!",
    WEBBER       = "They look scary... but they're just statues, right?",
    WINONA       = "That's some seriously ominous stonework.",
    WORTOX       = "Three shadowy friends frozen in a game! Hyuyu!",
    WARLY        = "A rather ominous set of chess pieces.",
    WORMWOOD     = "Scary!",
    WURT         = "Scary sculptures, florp.",
    WALTER       = "At least they won't move now, right?",
    WANDA        = "Three pieces, forever trapped in their final move.",
}

STRINGS.NAMES.CHESSPIECE_SHADOWCHESS = "Shadow Pieces Figure"
STRINGS.RECIPE_DESC.CHESSPIECE_SHADOWCHESS_DESC = "Three pieces bound to the eternal game."
SetItemsDescribeStrings("CHESSPIECE_SHADOWCHESS", CHESSPIECE_SHADOWCHESS)