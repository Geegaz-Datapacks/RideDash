# Get the player's item
execute on target run item replace block -30000000 0 1602 container.0 from entity @s weapon.mainhand

data remove storage rida:temp interaction

# Try to use the item
scoreboard players reset $item_used rida.var
execute store result score $item_used rida.var on vehicle run function rida:entity/ship/interaction/try_use_item

# Otherwise, try to ride the ship
execute unless score $item_used rida.var matches 1.. on vehicle run function rida:entity/ship/interaction/try_ride

data remove entity @s interaction