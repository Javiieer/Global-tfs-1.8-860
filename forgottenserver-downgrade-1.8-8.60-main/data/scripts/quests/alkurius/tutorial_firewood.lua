local cartPosition = Position(32060, 32270, 7)
local pilePosition = Position(32067, 32264, 7)
local ropePosition = Position(32067, 32265, 8)
local treePositions = {
    Position(32067, 32281, 7),
    Position(32073, 32276, 7),
    Position(32081, 32276, 7),
}
local cartId, branchId, treeId = 7751, 7752, 7753
local branchOwner = "rookgaardTutorialOwner"

local setup = GlobalEvent("RookgaardTutorialObjects")

function setup.onStartup()
    local cartTile = Tile(cartPosition)
    if cartTile and not cartTile:getItemById(cartId) then
        Game.createItem(cartId, 1, cartPosition)
    end

    local pileTile = Tile(pilePosition)
    local pileGround = pileTile and pileTile:getGround()
    if pileGround and pileGround:getId() == 4530 then
        pileGround:transform(7749)
    end

    local ropeTile = Tile(ropePosition)
    local ropeGround = ropeTile and ropeTile:getGround()
    if ropeGround and ropeGround:getId() == 7756 then
        ropeGround:transform(7762)
    end
    return true
end

setup:type("startup")
setup:register()

local firewood = Action()

function firewood.onUse(player, item, fromPosition, target)
    local stage = player:questKV("the-beginning"):scoped("zirella")
    if item:getId() == treeId then
        local treePosition = item:getPosition()
        local knownTree = false
        for _, position in ipairs(treePositions) do
            if position == treePosition then
                knownTree = true
                break
            end
        end
        if not knownTree then
            return false
        end
        if stage:get("greeting") ~= 6 then
            player:sendCancelMessage("Speak to Zirella about collecting firewood.")
            return true
        end

        local position = player:getPosition()
        for _, branch in ipairs(Tile(position):getItems() or {}) do
            if branch:getId() == branchId and branch:getCustomAttribute(branchOwner) == player:getGuid() then
                return true
            end
        end
        local branch = Game.createItem(branchId, 1, position)
        if branch then
            branch:setCustomAttribute(branchOwner, player:getGuid())
        end
        return true
    end

    if not target or not target:isItem() or target:getId() ~= cartId or target:getPosition() ~= cartPosition then
        return false
    end
    if stage:get("greeting") ~= 6 or item:getCustomAttribute(branchOwner) ~= player:getGuid()
        or fromPosition.x == CONTAINER_POSITION or fromPosition:getDistance(cartPosition) > 1 then
        player:sendCancelMessage("Drag your branch next to Zirella's cart and use it on the cart.")
        return true
    end
    if item:remove() then
        stage:set("greeting", 7)
        stage:set("journal", 7)
        cartPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
    end
    return true
end

firewood:id(treeId, branchId)
firewood:register()
