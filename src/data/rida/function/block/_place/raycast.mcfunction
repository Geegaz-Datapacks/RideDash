# Scan for the block that was just placed along the ray and on the adjacent blocks
execute if predicate rida:technical/is_custom_block run return run function rida:block/_place/macro with block ~ ~ ~ components."minecraft:custom_data".rida
execute positioned ~1 ~ ~ if predicate rida:technical/is_custom_block run return run function rida:block/_place/macro with block ~ ~ ~ components."minecraft:custom_data".rida
execute positioned ~-1 ~ ~ if predicate rida:technical/is_custom_block run return run function rida:block/_place/macro with block ~ ~ ~ components."minecraft:custom_data".rida
execute positioned ~ ~1 ~ if predicate rida:technical/is_custom_block run return run function rida:block/_place/macro with block ~ ~ ~ components."minecraft:custom_data".rida
execute positioned ~ ~-1 ~ if predicate rida:technical/is_custom_block run return run function rida:block/_place/macro with block ~ ~ ~ components."minecraft:custom_data".rida
execute positioned ~ ~ ~1 if predicate rida:technical/is_custom_block run return run function rida:block/_place/macro with block ~ ~ ~ components."minecraft:custom_data".rida
execute positioned ~ ~ ~-1 if predicate rida:technical/is_custom_block run return run function rida:block/_place/macro with block ~ ~ ~ components."minecraft:custom_data".rida

# Otherwise, advance the raycast
scoreboard players remove @s rida.var 1
execute positioned ^ ^ ^0.5 if score @s rida.var matches 1.. run function rida:block/_place/raycast