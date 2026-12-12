tag @s add rida.airbike_dock.docking

# Get the selector of the docking ship
execute as @n[type=cat,tag=rida.ship,tag=!rida.ridden,distance=..3] run function rida:block/airbike_dock/docking/on_ship/start
data modify entity @s data.rida.docking set from storage gu:main out

function rida:block/airbike_dock/update