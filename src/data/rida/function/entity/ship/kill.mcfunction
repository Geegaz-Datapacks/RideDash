execute on passengers if entity @s[type=item_display,tag=rida.ship_display.seat] run kill @s
execute on passengers if entity @s[type=item_display] run function rida:block/airbike_dock/assembling/on_display/drop
execute on passengers if entity @s[type=interaction] run kill @s

# TODO: fix the effects to make them appear at the right position

particle lava ^ ^ ^-1 0.2 0.2 0.2 0 5
particle large_smoke ^ ^ ^-1 0.2 0.2 0.2 0.02 10
particle block{block_state:{id:"blast_furnace"}} ^ ^0.1 ^-1 0.5 0.5 0.5 0.05 20
particle block{block_state:{id:"blast_furnace"}} ^ ^0.1 ^ 0.5 0.5 0.5 0.05 20
particle block{block_state:{id:"blast_furnace"}} ^ ^0.1 ^1 0.5 0.5 0.5 0.05 20

playsound minecraft:entity.item.break neutral @a[distance=..40] ~ ~ ~ 1.0 0.5
playsound minecraft:entity.creeper.death neutral @a[distance=..40] ~ ~ ~ 0.8 0.2

kill @s
#stopsound @a neutral entity.cat.death