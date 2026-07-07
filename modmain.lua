local _G      = GLOBAL
local require = _G.require

local INIT_STRINGS =
{
    "strings",
}

for _, v in pairs(INIT_STRINGS) do
    require("strings/jes_"..v)
end

modimport("main/init_main")
-- modimport("postinit/init_postinit")