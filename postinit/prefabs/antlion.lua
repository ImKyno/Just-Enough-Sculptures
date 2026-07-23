local _G            = GLOBAL
local LootTables    = _G.LootTables
local SKETCH_CHANCE = TUNING.JES_COMMON_SKETCH_CHANCE

local function AntlionPostInit()
    if LootTables and LootTables.antlion then
        table.insert(LootTables.antlion, { "chesspiece_spike_low_sketch", SKETCH_CHANCE + 0.90 })
        table.insert(LootTables.antlion, { "chesspiece_castle_sketch",    SKETCH_CHANCE + 0.90 })
    end
end

AddSimPostInit(AntlionPostInit)