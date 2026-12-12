stopsound @a[distance=..40] * minecraft:block.chest.locked
title @s actionbar ""

tag @s add rida.interacted
execute positioned ~ ~0.5 ~ as @e[type=item_display,tag=rida.airbike_dock,distance=..0.1] run function rida:block/airbike_dock/interaction/main
tag @s remove rida.interacted