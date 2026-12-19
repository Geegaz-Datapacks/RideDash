advancement revoke @s only rida:technical/interacted_ship

tag @s add rida.interacted
execute as @n[type=interaction,tag=rida.ship_interaction,distance=..10,nbt={interaction:{}}] at @s run function rida:entity/ship/interaction/on_interaction/interacted
tag @s remove rida.interacted