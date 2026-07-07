local _G              = GLOBAL
local require         = _G.require
local resolvefilepath = _G.resolvefilepath

Assets =
{
    Asset("IMAGE", "images/inventoryimages/jes_inventoryimages.tex"),
    Asset("ATLAS", "images/inventoryimages/jes_inventoryimages.xml"),
    Asset("ATLAS_BUILD", "images/inventoryimages/jes_inventoryimages.xml", 256),
}

local JES_ICONS =
{
    "chesspiece_number_0_marble",
    "chesspiece_number_0_moonglass",
    "chesspiece_number_0_stone",
    "chesspiece_number_1_marble",
    "chesspiece_number_1_moonglass",
    "chesspiece_number_1_stone",
    "chesspiece_number_2_marble",
    "chesspiece_number_2_moonglass",
    "chesspiece_number_2_stone",
    "chesspiece_number_3_marble",
    "chesspiece_number_3_moonglass",
    "chesspiece_number_3_stone",
    "chesspiece_number_4_marble",
    "chesspiece_number_4_moonglass",
    "chesspiece_number_4_stone",
    "chesspiece_number_5_marble",
    "chesspiece_number_5_moonglass",
    "chesspiece_number_5_stone",
    "chesspiece_number_6_marble",
    "chesspiece_number_6_moonglass",
    "chesspiece_number_6_stone",
    "chesspiece_number_7_marble",
    "chesspiece_number_7_moonglass",
    "chesspiece_number_7_stone",
    "chesspiece_number_8_marble",
    "chesspiece_number_8_moonglass",
    "chesspiece_number_8_stone",
    "chesspiece_number_9_marble",
    "chesspiece_number_9_moonglass",
    "chesspiece_number_9_stone",
}

for k, v in pairs(JES_ICONS) do
    RegisterInventoryItemAtlas("images/inventoryimages/jes_inventoryimages.xml", v..".tex")
end

-- Hack for mod items not appearing in Mini Signs.
local _GetInventoryItemAtlas = _G.GetInventoryItemAtlas
_G.GetInventoryItemAtlas = function(name, ...)
    local myatlas = resolvefilepath("images/inventoryimages/jes_inventoryimages.xml")

    if _G.TheSim:AtlasContains(myatlas, name) then
        return myatlas
    end

    return _GetInventoryItemAtlas(name, ...)
end