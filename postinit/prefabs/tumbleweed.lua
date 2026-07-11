local _G           = GLOBAL
local SKETCH_CANCE = TUNING.JES_TUMBLEWEED_SKETCH_CHANCE

-- Tumbleweed is basically the universal source for sketches
-- that are no longer available e.g. No more Harp Statues to destroy.
local function TumbleweedPostInit(inst)
    if not _G.TheWorld.ismastersim then
        return inst
    end

    inst:ListenForEvent("picked", function(inst, data)
        local x, y, z = inst.Transform:GetWorldPosition()

        if math.random() < SKETCH_CANCE + 0.04 then
            _G.SpawnPrefab("chesspiece_pillar_sketch").Transform:SetPosition(x, y, z)
        end

        if math.random() < SKETCH_CANCE + 0.04 then
            _G.SpawnPrefab("chesspiece_harp_sketch").Transform:SetPosition(x, y, z)
        end

        if math.random() < SKETCH_CANCE + 0.02 then
            _G.SpawnPrefab("chesspiece_angel_sketch").Transform:SetPosition(x, y, z)
        end

        if math.random() < SKETCH_CANCE + 0.04  then
            _G.SpawnPrefab("chesspiece_comedy_sketch").Transform:SetPosition(x, y, z)
        end

        if math.random() < SKETCH_CANCE + 0.04  then
            _G.SpawnPrefab("chesspiece_tragedy_sketch").Transform:SetPosition(x, y, z)
        end

        if math.random() < SKETCH_CANCE + 0.04  then
            _G.SpawnPrefab("chesspiece_vase_sketch").Transform:SetPosition(x, y, z)
        end

        if math.random() < SKETCH_CANCE + 0.04  then
            _G.SpawnPrefab("chesspiece_pawn2_sketch").Transform:SetPosition(x, y, z)
        end

        -- WOW. You don't have friends and had to come here to get a heart statue, do you?
        if math.random() < SKETCH_CANCE + 0.04  then
            _G.SpawnPrefab("chesspiece_heart_sketch").Transform:SetPosition(x, y, z)
        end
    end)
end

AddPrefabPostInit("tumbleweed", TumbleweedPostInit)