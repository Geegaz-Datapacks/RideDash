tag @s remove rida.airbike_dock.docking
function rida:block/airbike_dock/docking/disable_ship with entity @s data.rida

say Stopped docking
execute positioned ~ ~-0.5 ~ run function rida:block/airbike_dock/update