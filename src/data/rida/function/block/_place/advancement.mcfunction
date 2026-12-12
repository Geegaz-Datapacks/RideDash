advancement revoke @s only rida:technical/custom_block_placed

# Raycast distance = interaction range, but the raycast moves in increments of 0.5
execute store result score @s rida.var run attribute @s block_interaction_range get 2
execute anchored eyes positioned ^ ^ ^0.2 run function rida:block/_place/raycast