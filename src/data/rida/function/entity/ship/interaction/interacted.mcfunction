# Get the player's item
execute on target run item replace block -30000000 0 1602 container.0 from entity @s weapon.mainhand

# TODO: fix interaction code (item test is called on all displays and dyes should be put in the dock's assembling functions)

scoreboard players reset #rida.success rida.var
execute store result score #rida.success rida.var on vehicle on passengers if entity @s[type=item_display] at @s run function rida:entity/ship/interaction/try_use_item

# If an item was used successfuly on the ship, make the player use it (lower the count, add damage...)
execute if score #rida.success rida.var matches 1..9 on target if entity @s[gamemode=!creative] run function rida:entity/ship/interaction/on_player/use_item_count
execute if score #rida.success rida.var matches 10..19 on target if entity @s[gamemode=!creative] run function rida:entity/ship/interaction/on_player/use_item_damage
# Swing the hand if an item was used successfuly
execute if score #rida.success rida.var matches 1.. on target run swing @s

# Otherwise, try to ride the ship
execute unless score #rida.success rida.var matches 1.. run function rida:entity/ship/interaction/try_ride

data remove entity @s interaction