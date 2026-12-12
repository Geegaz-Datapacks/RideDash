# Docking & assembling are exclusive, so skip tests if dock is currently assembling
execute if entity @s[tag=rida.airbike_dock.assembling] run return fail

# Otherwise, check if we should start/stop docking
execute if entity @s[tag=!rida.airbike_dock.docking] if entity @e[type=cat,tag=rida.ship,tag=!rida.ridden,distance=..3,limit=1] run function rida:block/airbike_dock/docking/start
execute if entity @s[tag=rida.airbike_dock.docking] unless entity @e[type=cat,tag=rida.ship,tag=!rida.ridden,distance=..0.1,limit=1] run function rida:block/airbike_dock/docking/stop