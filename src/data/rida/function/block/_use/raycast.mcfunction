# Check for the block that was just interacted with
execute if block ~ ~ ~ #rida:custom_blocks if data block ~ ~ ~ components."minecraft:custom_data".rida.custom_block run return run function rida:block/_use/macro with block ~ ~ ~ components."minecraft:custom_data".rida
# Otherwise, advance the raycast
scoreboard players remove @s rida.var 1
execute positioned ^ ^ ^0.01 if score @s rida.var matches 1.. run function rida:block/_use/raycast