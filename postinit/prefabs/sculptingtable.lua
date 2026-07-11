local _G            = GLOBAL
local require       = _G.require
local UpvalueHacker = require("tools/jes_upvaluehacker")

local function SculptingTablePostInit(inst)
    local _AddSketch = UpvalueHacker.GetUpvalue(_G.Prefabs.sculptingtable.fn, "ongivenitem", "AddSketch")

    local function AddSketch(inst, sketch) -- Allows one sketch to teach multiple recipes.
        _AddSketch(inst, sketch)

        if sketch:GetSpecificSketchPrefab() == "chesspiece_spike_low_sketch" then
            local recipes =
            {
                "chesspiece_spike_low",
                "chesspiece_spike_med",
                "chesspiece_spike_big",
            }

            for k, v in pairs(recipes) do
                if inst.components.craftingstation ~= nil then
                    inst.components.craftingstation:LearnItem(v.."_sketch", v.."_builder")
                end
            end
        end
    end

    UpvalueHacker.SetUpvalue(_G.Prefabs.sculptingtable.fn, AddSketch, "ongivenitem", "AddSketch")

    inst:AddTag("sculpting_station")

    if not _G.TheWorld.ismastersim then
        return inst
    end
end

AddPrefabPostInit("sculptingtable", SculptingTablePostInit)