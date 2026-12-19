advancement revoke @s only rida:technical/attacked_ship

tag @s add rida.attacked
execute as @n[type=interaction,tag=rida.ship_interaction,distance=..10,nbt={attack:{}}] at @s run function rida:entity/ship/interaction/on_interaction/attacked
tag @s remove rida.attacked