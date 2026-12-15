# qb-inventory_shim

Compatibility shim for **PhatDaddy Development's pdd_inventory**. It lets **QB-Core** run pdd_inventory in place of qb-inventory.

This is **not** the real qb-inventory and it is **not standalone**. It is a tiny resource that answers to the name `qb-inventory` and forwards every export to pdd_inventory, which does the real work. pdd_inventory is required.

> **Do not use this on QBox.** qbx_core refuses to run when it sees a `qb-inventory`. QBox uses [ox_inventory-shim](https://github.com/PhatDaddyDevelopment/ox_inventory-shim).

| | |
|---|---|
| Frameworks | QB-Core only |
| Not for | QBox, ESX |
| Requires | pdd_inventory **0.25.0** or newer, and pdd_bridge |
| Docs | https://docs.phatdaddydevelopment.com |

## Install

1. Download this repo (Code > Download ZIP, or the release zip).
2. The folder that matters is `qb-inventory/`. If your download folder is named `qb-inventory_shim-main`, open it and copy the inner `qb-inventory` folder. The folder you put in `resources` must be named exactly `qb-inventory`.
3. **Delete the real qb-inventory** (or move it out of `resources`). Never run both.
4. **Keep qb-shops stopped.** pdd_inventory has its own shops; opening a registered qb-shops shop from another script is not supported.
5. Start order in server.cfg:
```
ensure oxmysql
ensure ox_lib
ensure qb-core
ensure pdd_bridge
ensure pdd_inventory
ensure qb-inventory   # this shim
```
qb-core only checks that the resource exists, so the shim may start before or after qb-core.

## Not supported
qb-inventory hooks/listeners and opening a registered shop from another script. pdd_inventory returns a safe default and prints one line.

## Restarting
The shim depends on pdd_inventory, so `restart pdd_inventory` also stops the shim. Run `ensure qb-inventory` afterwards.

## License
All rights reserved. Copyright PhatDaddy Development. Free to use with pdd_inventory on your own server; no redistribution or resale.

