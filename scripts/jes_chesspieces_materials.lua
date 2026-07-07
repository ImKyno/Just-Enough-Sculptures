local JES_CHESSPIECES_MATERIALS =
{
    marble               =
    {
        prefab           = "marble",
        loot             = { "marble" },
        gymweight        = TUNING.JES_CHESSPIECES_GYMWEIGHT,

        ingredients      =
        {
            {
                prefab   = "marble",
                value    = TUNING.JES_CHESSPIECES_INGREDIENT_VALUE,
            },
        },

        symbols          =
        {
            swapfile = "marble",
            symbol   = "marble01",
            material = "marble",
        },
    },

    moonglass            =
    {
        prefab           = "moonglass",
        loot             = { "moonglass" },
        gymweight        = TUNING.JES_CHESSPIECES_GYMWEIGHT,

        ingredients      =
        {
            {
                prefab   = "moonglass",
                value    = TUNING.JES_CHESSPIECES_INGREDIENT_VALUE,
            },
        },

        symbols          =
        {
            swapfile = "moonglass",
            symbol   = "moonglass01",
            material = "moonglass",
        },
    },

    stone                =
    {
        prefab           = "cutstone",
        loot             = { "cutstone" },
        gymweight        = TUNING.JES_CHESSPIECES_GYMWEIGHT,

        ingredients      =
        {
            {
                prefab   = "cutstone",
                value    = TUNING.JES_CHESSPIECES_INGREDIENT_VALUE,
            },
        },

        symbols          =
        {
            swapfile = "cutstone",
            symbol   = "cutstone01",
            material = "cutstone",
        },
    },
}

return JES_CHESSPIECES_MATERIALS