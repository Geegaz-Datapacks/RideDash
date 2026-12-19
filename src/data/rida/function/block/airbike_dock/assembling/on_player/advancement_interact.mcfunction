advancement revoke @s only rida:technical/interacted_dock_assembling

tag @s add rida.interacted
execute as @n[type=interaction,tag=rida.assembling_interaction,distance=..20,nbt={interaction:{}}] at @s run function rida:block/airbike_dock/assembling/on_interaction/interacted
tag @s remove rida.interacted