advancement revoke @s only rida:technical/custom_block_used

say Block used

# For the interaction the raycast is a bit more precise
execute store result score @s rida.var run attribute @s block_interaction_range get 100
execute anchored eyes run function rida:block/_use/raycast