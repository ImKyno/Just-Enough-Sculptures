local _G = GLOBAL

local INIT_POSTINIT_PREFABS =
{
    "antlion",
    "glommer",
    "marblepillar",
    "player",
    "sculptingtable",
    "shark",
    "statue_marble",
    "statueharp",
    "tumbleweed",
}

for _, v in pairs(INIT_POSTINIT_PREFABS) do
    modimport("postinit/prefabs/"..v)
end