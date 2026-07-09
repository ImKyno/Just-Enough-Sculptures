local _G = GLOBAL

local INIT_POSTINIT_PREFABS =
{
    "glommer",
    "marblepillar",
    "player",
    "sculptingtable",
    "statue_marble",
    "statueharp",
    "tumbleweed",
}

for _, v in pairs(INIT_POSTINIT_PREFABS) do
    modimport("postinit/prefabs/"..v)
end