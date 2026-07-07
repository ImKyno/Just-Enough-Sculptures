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

-- Not to be confused with the above, this is game env instead of mod env.
-- NEEDS TO BE LOADED AFTER STRINGS AND MAIN IMPORTS.
require("jes_main")

-- modimport("postinit/init_postinit")