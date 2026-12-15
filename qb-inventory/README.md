# qb-inventory (PDD compat shim)
**Author:** PhatDaddy Development

Tiny resource that answers to the name `qb-inventory` and forwards every export to `pdd_inventory`.
qb-core 1.3 and almost every qb script (shops, police, vehicle trunks, drugs) call `exports['qb-inventory']:...`, so this folder has to
exist when you run QB-Core. It replaces the real qb-inventory: DELETE or rename the real one, never run both.

Install: put this folder in `resources` as `qb-inventory`. Start order: `oxmysql`, `ox_lib`, `qb-core`, `pdd_bridge`, `pdd_inventory`, `qb-inventory`
(qb-core only checks that the resource is not missing, so it may start before or after qb-core).

Do NOT install this on QBox (qbx_core refuses to run when it sees a qb-inventory). QBox uses the `ox_inventory` shim.

Not supported (pdd_inventory returns a safe default and prints one line): qb-inventory hooks/listeners, opening a registered shop from another script
(shops open at their own marker, edit them in the admin panel).

## Restarting
This shim depends on pdd_inventory, so `restart pdd_inventory` also stops it. Run `ensure qb-inventory` afterwards.
