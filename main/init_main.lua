local INIT_MAIN =
{
    "jes_assets",
    "jes_prefabs",
    "jes_tuning",
    "jes_recipes",
    -- "jes_recipes_sorting",
}

for _, v in pairs(INIT_MAIN) do
    modimport("main/"..v)
end

if TUNING.JES_SCRAPBOOK then
    modimport("main/jes_scrapbook")
end