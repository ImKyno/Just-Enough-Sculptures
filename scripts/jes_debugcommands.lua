if not TUNING.JES_DEBUG_MODE then
    return
end

local MATERIALS =
{
    "marble",
    "moonglass",
    "stone",
}

local MATERIAL_TO_PREFAB =
{
    marble    = "marble",
    moonglass = "moonglass",
    stone     = "cutstone",
}

-- Spawns a specific statue already in the Potter's Wheel.
-- c_spawnstatue("chesspiece_number_0", "marble")
-- c_spawnstatue("chesspiece_number_0", "moonglas")
-- c_spawnstatue("chesspiece_number_0", "stone")
function c_spawnstatue(piece, material)
    if piece == nil then
        return
    end

    -- If no material is chosen, use marble as the default.
    material = MATERIAL_TO_PREFAB[material] and material or "marble"

    local pos     = ConsoleWorldPosition()
    local x, y, z = pos:Get()

    local station = SpawnPrefab("sculptingtable")

    station.Transform:SetPosition(x, y, z)
    station.components.trader.onaccept(station, nil, SpawnPrefab(MATERIAL_TO_PREFAB[material]))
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
        for _, material in ipairs(MATERIALS) do
            local row     = index % rows
            local col     = math.floor(index / rows)
            local station = SpawnPrefab("sculptingtable")

            if station then
                station.Transform:SetPosition(x + col * spacing, y, z + row * spacing)
                station.components.trader.onaccept(station, nil, SpawnPrefab(MATERIAL_TO_PREFAB[material]))
                station:CreateItem("chesspiece_number_"..number)
            end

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
        for _, material in ipairs(MATERIALS) do
            local letter  = string.char(ascii)
            local row     = index % rows
            local col     = math.floor(index / rows)
            local station = SpawnPrefab("sculptingtable")

            if station then
                station.Transform:SetPosition(x + col * spacing, y, z + row * spacing)
                station.components.trader.onaccept(station, nil, SpawnPrefab(MATERIAL_TO_PREFAB[material]))
                station:CreateItem("chesspiece_letter_" .. letter)
            end

            index = index + 1
        end
    end
end