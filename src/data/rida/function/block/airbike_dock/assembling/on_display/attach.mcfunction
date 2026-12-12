tag @s remove rida.airbike_dock_display
ride @s mount @n[type=cat,tag=rida.assembling_target,distance=..1]

data modify storage rida:temp ship.parts.nose set from entity @s item.components."minecraft:container"[{slot:0}]
data modify storage rida:temp ship.parts.body set from entity @s item.components."minecraft:container"[{slot:1}]
data modify storage rida:temp ship.parts.thruster set from entity @s item.components."minecraft:container"[{slot:3}]