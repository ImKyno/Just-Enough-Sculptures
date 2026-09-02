local _G = GLOBAL

local INIT_POSTINIT_PREFABS =
{
    "antlion",
    "chester",
    "critterlab",
    "glommer",
    "marblepillar",
    "player",
    "sculptingtable",
    "shadowchesspieces",
    "shark",
    "spat",
    "spiderqueen",
    "statue_marble",
    "statueharp",
    "tumbleweed",
}

for _, v in pairs(INIT_POSTINIT_PREFABS) do
    modimport("postinit/prefabs/"..v)
end