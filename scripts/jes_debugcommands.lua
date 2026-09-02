if not TUNING.JES_DEBUG_MODE then
    return
end

local MATERIALS =
{
    marble    = "marble",
    moonglass = "moonglass",
    stone     = "cutstone",
}

local SKETCHES =
{
    "chesspiece_glommer_sketch",
    "chesspiece_harp_sketch",
    "chesspiece_angel_sketch",
    "chesspiece_pillar_sketch",
    "chesspiece_comedy_sketch",
    "chesspiece_tragedy_sketch",
    "chesspiece_vase_sketch",
    "chesspiece_pawn2_sketch",
    "chesspiece_heart_sketch",
    "chesspiece_spike_low_sketch",
    "chesspiece_castle_sketch",
    "chesspiece_jawsbreaker_sketch",
    "chesspiece_spiderqueen_sketch",
    "chesspiece_spat_sketch",
    "chesspiece_critters_sketch",
    "chesspiece_chester_sketch",
    "chesspiece_shadowchess_sketch",
}

-- Gives all Modded Sketches.
function c_giveallsketches()
    local player = ConsoleCommandPlayer()

    if player ~= nil then
        c_select(player)

        for k, v in pairs(SKETCHES) do
            c_give(v, nil, true)
        end
    end
end

-- Spawns a specific statue already in the Potter's Wheel.
-- c_spawnstatue("chesspiece_number_0", "marble")
-- c_spawnstatue("chesspiece_number_0", "moonglass")
-- c_spawnstatue("chesspiece_number_0", "stone")
function c_spawnstatue(piece, material)
    if piece == nil then
        return
    end

    -- If no material is chosen, use marble as the default.
    material = MATERIALS[material] or MATERIALS.marble

    local pos     = ConsoleWorldPosition()
    local x, y, z = pos:Get()

    local station = SpawnPrefab("sculptingtable")
    station.Transform:SetPosition(x, y, z)

    station.components.trader.onaccept(station, nil, SpawnPrefab(material))
    station:CreateItem(piece)
end

-- Spawns all Number Figures (0-9) already in the Potter's Wheel.
function c_spawnallnumericstatues()
    local pos     = ConsoleWorldPosition()
    local x, y, z = pos:Get()

    local rows    = 6
    local spacing = 4
    local index   = 0

    for number = 0, 9 do
        for _, material in pairs(MATERIALS) do
            local row     = index % rows
            local col     = math.floor(index / rows)

            local station = SpawnPrefab("sculptingtable")
            station.Transform:SetPosition(x + col * spacing, y, z + row * spacing)

            station.components.trader.onaccept(station, nil, SpawnPrefab(material))
            station:CreateItem("chesspiece_number_"..number)

            index = index + 1
        end
    end
end

-- Spawns all Letter Figures (A-Z) already in the Potter's Wheel.
function c_spawnallletterstatues()
    local pos     = ConsoleWorldPosition()
    local x, y, z = pos:Get()

    local rows    = 6
    local spacing = 4
    local index   = 0

    for ascii = string.byte("a"), string.byte("z") do
        for _, material in pairs(MATERIALS) do
            local letter  = string.char(ascii)
            local row     = index % rows
            local col     = math.floor(index / rows)

            local station = SpawnPrefab("sculptingtable")
            station.Transform:SetPosition(x + col * spacing, y, z + row * spacing)

            station.components.trader.onaccept(station, nil, SpawnPrefab(material))
            station:CreateItem("chesspiece_letter_"..letter)

            index = index + 1
        end
    end
end