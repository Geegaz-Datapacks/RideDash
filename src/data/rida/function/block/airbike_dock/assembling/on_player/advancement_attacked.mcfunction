advancement revoke @s only rida:technical/attacked_dock_assembling

tag @s add rida.attacked
execute as @n[type=interaction,tag=rida.assembling_interaction,distance=..20,nbt={attack:{}}] at @s run function rida:block/airbike_dock/assembling/on_interaction/attacked
tag @s remove rida.attacked