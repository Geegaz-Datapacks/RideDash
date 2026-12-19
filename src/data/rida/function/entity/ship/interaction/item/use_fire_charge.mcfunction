# Skip if the ship is already fully refueled
execute if score @s rida.fuel >= @s rida.stat.fuel run return fail

function rida:entity/ship/refuel

playsound rida:entity.airbike.refuel neutral @a[distance=..40]
particle trial_spawner_detection ~ ~1 ~ 0.5 0.1 0.5 0 10

execute as @p[tag=rida.interacted] run function rida:entity/ship/interaction/on_player/use_item_count

return 1