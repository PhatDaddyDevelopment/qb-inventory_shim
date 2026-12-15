fx_version "cerulean"
game "gta5"
lua54 "yes"

name        "qb-inventory"
description "PDD compatibility shim: answers as qb-inventory and forwards every call to pdd_inventory"
author      "PhatDaddy Development"
-- qb-core only checks that a resource named qb-inventory exists. Scripts that read the version metadata see this number.
version     "2.2.3"

dependencies {
    "pdd_inventory",
}

server_script "server.lua"
client_script "client.lua"
