local _G = GLOBAL

local function SculptingTablePostInit(inst)
    inst:AddTag("sculpting_station")
end

AddPrefabPostInit("sculptingtable", SculptingTablePostInit)