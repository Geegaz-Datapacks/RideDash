# Ship tick
execute as @e[type=cat,tag=rida.ship] at @s run function rida:entity/ship/tick
execute as @e[type=item_display,tag=rida.ship_display.seat] at @s on vehicle unless function rida:entity/ship/check_alive run function rida:entity/ship/kill
# Ship summoning
execute as @e[type=armor_stand,tag=rida.summon] at @s run function rida:entity/ship/summon

# Remove "riding" tag and reset player
execute as @a[tag=rida.riding,predicate=!rida:technical/is_riding_ship] run function rida:entity/ship/on_player/stopped_riding_ship

# Make sure the LOAD-BEARING MARKER is teleported back to the forceloaded chunk
tp 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 -30000000 0 1600