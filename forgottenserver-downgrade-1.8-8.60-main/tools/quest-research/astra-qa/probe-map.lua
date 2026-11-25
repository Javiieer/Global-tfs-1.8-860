-- Install in data/scripts only in the isolated TFS copy.
local window = os.getenv("MATEUZ_MAP_QA_REGION")
if not window then return end
local minX, minY, minZ, maxX, maxY, maxZ = window:match("^(%d+),(%d+),(%d+):(%d+),(%d+),(%d+)$")
minX, minY, minZ = tonumber(minX), tonumber(minY), tonumber(minZ)
maxX, maxY, maxZ = tonumber(maxX), tonumber(maxY), tonumber(maxZ)
assert(minX and minX <= maxX and minY <= maxY and minZ <= maxZ and maxX < 65535 and maxY < 65535 and maxZ <= 15,
    "Invalid MATEUZ_MAP_QA_REGION")
local floorFlags = {
    TILESTATE_FLOORCHANGE_DOWN, TILESTATE_FLOORCHANGE_NORTH,
    TILESTATE_FLOORCHANGE_SOUTH, TILESTATE_FLOORCHANGE_EAST,
    TILESTATE_FLOORCHANGE_WEST, TILESTATE_FLOORCHANGE_SOUTH_ALT,
    TILESTATE_FLOORCHANGE_EAST_ALT
}

local probe = GlobalEvent("QuestQaMapProbe")
function probe.onStartup()
    local output = assert(io.open("quest-tiles.tsv", "w"))
    for z = minZ, maxZ do
        for y = minY, maxY do
            for x = minX, maxX do
                local tile = Tile(x, y, z)
                local ground = tile and tile:getGround()
                if ground then
                    local ids = {}
                    local height = ground:hasProperty(CONST_PROP_HASHEIGHT) and 1 or 0
                    for _, item in ipairs(tile:getItems() or {}) do
                        ids[#ids + 1] = tostring(item:getId())
                        if item:hasProperty(CONST_PROP_HASHEIGHT) then height = height + 1 end
                    end
                    local flags = 0
                    for index, flag in ipairs(floorFlags) do
                        if tile:hasFlag(flag) then flags = flags + 2 ^ (index - 1) end
                    end
                    output:write(("%d\t%d\t%d\t%d\t%d\t%d\t%d\t%s|%d\n"):format(
                        x, y, z, ground:getId(), tile:hasFlag(TILESTATE_IMMOVABLEBLOCKSOLID) and 1 or 0,
                        flags, tile:isRopeSpot() and 1 or 0, table.concat(ids, ","), height))
                end
            end
        end
    end
    output:close()
    print("[Quest QA] Exported quest-tiles.tsv")
    return true
end
probe:register()
