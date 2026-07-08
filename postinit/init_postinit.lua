local _G = GLOBAL

local INIT_POSTINIT_PREFABS =
{
    "glommer",
    "sculptingtable",
}

for _, v in pairs(INIT_POSTINIT_PREFABS) do
    modimport("postinit/prefabs/"..v)
end