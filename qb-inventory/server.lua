-- qb-inventory compat shim (server).
-- qb-core 1.3 and every qb script call exports['qb-inventory']:Something(...). This resource owns that name and forwards each
-- call to pdd_inventory, which does the real work. Do not put logic here. Fixes go in pdd_inventory (server/compat/framework.lua).
-- Argument order differences between qb-inventory and the ox style exports pdd_inventory registers are handled below, nothing else.

local P = 'pdd_inventory'

local function pdd(name, ...)
    return exports[P][name](exports[P], ...)
end

-- Same name, same arguments, forwarded to the qb_<Name> export.
local direct = {
    'LoadInventory', 'SaveInventory', 'GetInventory', 'GetItemBySlot', 'GetFirstSlotByItem', 'GetSlotsByItem', 'GetTotalWeight',
    'GetSlots', 'GetFreeWeight', 'GetItemCount', 'SetItemData', 'SetInventory', 'UseItem', 'OpenInventory', 'CreateInventory',
    'CreateShop', 'OpenShop', 'CloseInventory', 'ClearStash', 'RemoveInventory', 'AddHook', 'RemoveHook', 'AddListener', 'RemoveListener',
}
for _, name in ipairs(direct) do
    exports(name, function(...) return pdd('qb_' .. name, ...) end)
end

-- Same name, existing pdd export with the same meaning.
for _, name in ipairs({ 'HasItem', 'GetItemByName', 'GetItemsByName', 'CanAddItem', 'ClearInventory' }) do
    exports(name, function(...) return pdd(name, ...) end)
end

-- qb order is (identifier, item, amount, slot, info, reason); pdd (ox order) is (inv, item, count, metadata, slot).
exports('AddItem', function(identifier, item, amount, slot, info)
    if type(info) ~= 'table' then info = nil end
    if type(slot) ~= 'number' then slot = nil end
    local ok = pdd('AddItem', identifier, item, amount, info, slot)
    return ok and true or false
end)

-- qb order is (identifier, item, amount, slot, reason).
exports('RemoveItem', function(identifier, item, amount, slot)
    if type(slot) ~= 'number' then slot = nil end
    local ok = pdd('RemoveItem', identifier, item, amount, nil, slot)
    return ok and true or false
end)

exports('OpenInventoryById', function(source, targetId)
    return pdd('forceOpenInventory', source, 'player', { id = targetId })
end)
