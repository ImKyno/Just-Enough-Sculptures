name                           = "Just Enough Statues"
version                        = "1.5-A"

description                    =
[[
󰀏 Adds brand-new Sculptures to the Potter's Wheel!

󰀌 Mod Version: 1.5-A
󰀧 Update: Mod Launch
]]

author                         = "Kyno, glooms and Pep 󰀃"
api_version                    = 10
priority                       = -20

dst_compatible                 = true
all_clients_require_mod        = true
client_only_mod                = false

server_filter_tags             = { "Just Enough Statues", "JES", "Statues", "Entertainment", "Kyno" }

icon                           = "ModiconJES.tex"
icon_atlas                     = "ModiconJES.xml"

local NONE_LABEL               = ""
local NONE_OPTIONS             =
{
    {
        description            = "",
        data                   = false
    }
}

local GENERAL_LABEL            = "General Options"
local GENERAL_HOVER            = "General options for the entire Mod."

local SEPARATOR_LABEL          = "- - - - - - - - - - - - - -"
local SEPARATOR_HOVER          = "- - - - - - - - - - - - - -"

local SCRAPBOOK_LABEL          = "Mod Scrapbook"
local SCRAPBOOK_HOVER          = "Choose if the Mod's contents should be added to the Scrapbook."
local SCRAPBOOK_OPTIONS        =
{
    {
        description            = "Disabled",
        hover                  = "Default Scrapbook.",
        data                   = false
    },
    {
        description            = "Enabled",
        hover                  = "Mod's contents will be added to the Scrapbook.",
        data                   = true
    }
}

configuration_options          =
{
    -- There's just one option to justify using this separator...
    --[[
    {
        name                   = "GENERAL",
        label                  = GENERAL_LABEL,
        hover                  = GENERAL_HOVER,
        options                = NONE_OPTIONS,
        default                = false
    },
    ]]--
    {
        name                   = "SCRAPBOOK",
        label                  = SCRAPBOOK_LABEL,
        hover                  = SCRAPBOOK_HOVER,
        options                = SCRAPBOOK_OPTIONS,
        default                = true
    },
}