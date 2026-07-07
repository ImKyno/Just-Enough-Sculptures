name                           = "Just Enough Sculptures"
version                        = "1.0-A"

description                    =
[[
󰀪 Adds new Sculptures to the Potter's Wheel!

󰀌 Mod Version: 1.0-A
󰀧 Update: Mod Launch
]]

author                         = "Kyno 󰀃"
api_version                    = 10
priority                       = -20

dst_compatible                 = true
all_clients_require_mod        = true
client_only_mod                = false

server_filter_tags             = { "Just Enough Sculptures", "JES", "Sculptures", "Entertainment", "Kyno" }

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

local MOD_SCRAPBOOK_LABEL      = "Mod Scrapbook"
local MOD_SCRAPBOOK_HOVER      = "Choose if the Mod's contents should be added to the Scrapbook."
local MOD_SCRAPBOOK_OPTIONS    =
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
    {
        name                   = "GENERAL",
        label                  = GENERAL_LABEL,
        hover                  = GENERAL_HOVER,
        options                = NONE_OPTIONS,
        default                = false
    },
    {
        name                   = "MOD_SCRAPBOOK",
        label                  = MOD_SCRAPBOOK_LABEL,
        hover                  = MOD_SCRAPBOOK_HOVER,
        options                = MOD_SCRAPBOOK_OPTIONS,
        default                = true
    },
}