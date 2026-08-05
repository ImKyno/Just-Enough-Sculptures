local _G = GLOBAL

local INIT_POSTINIT_PREFABS =
{
    "antlion",
    "critterlab",
    "glommer",
    "marblepillar",
    "player",
    "sculptingtable",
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