advancement revoke @s only rida:technical/custom_block_placed

say Block placed

# Raycast distance = interaction range (with a little margin)
execute store result score @s rida.var run attribute @s block_interaction_range get 2.2
execute anchored eyes run function rida:block/_place/raycast