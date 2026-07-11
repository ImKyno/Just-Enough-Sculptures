local _G         = GLOBAL
local LootTables = _G.LootTables

local function AntlionPostInit()
    if LootTables and LootTables.antlion then
        table.insert(LootTables.antlion, { "chesspiece_spike_low_sketch", 1.00 })
        table.insert(LootTables.antlion, { "chesspiece_castle_sketch",    1.00 })
    end
end

AddSimPostInit(AntlionPostInit)