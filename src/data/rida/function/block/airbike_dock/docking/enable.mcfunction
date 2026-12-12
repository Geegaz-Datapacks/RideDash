tag @s add rida.airbike_dock.docking
execute as @n[type=cat,tag=rida.ship,tag=!rida.ridden,distance=..3] run function rida:block/airbike_dock/docking/enable_ship
data modify entity @s data.rida.docking set from storage gu:main out

say Started docking
execute positioned ~ ~-0.5 ~ run function rida:block/airbike_dock/update