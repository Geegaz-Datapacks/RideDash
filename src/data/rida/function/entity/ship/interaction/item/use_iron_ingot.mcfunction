execute store result score $health rida.var run data get entity @s Health
execute store result score $max_health rida.var run attribute @s max_health get
# Skip if the ship is already fully healed
execute if score $health rida.var >= $max_health rida.var run return fail

# Increase the current health
scoreboard players operation $health rida.var += #rida.INGOT_HEALS rida.var
execute store result entity @s Health float 1.0 run scoreboard players operation $health rida.var < $max_health rida.var

playsound rida:entity.airbike.fix neutral @a[distance=..40]

execute as @p[tag=rida.interacted] run function rida:entity/ship/interaction/on_player/use_item_count

return 2