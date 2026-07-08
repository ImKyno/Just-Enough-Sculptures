local _G               = GLOBAL
local require          = _G.require
local ScrapbookPrefabs = require("scrapbook_prefabs")
local ScrapbookData    = require("screens/redux/scrapbookdata")
local JES_SCRAPBOOK    = require("jes_chesspieces_data").JES_SCRAPBOOK

for k, v in pairs(JES_SCRAPBOOK) do
    ScrapbookPrefabs[k] = true
    ScrapbookData[k]    = v
end