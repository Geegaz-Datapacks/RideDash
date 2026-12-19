swing @s mainhand
execute if entity @s[gamemode=creative] run return fail

# Add 1 to the item's damage
scoreboard players add $item_damage rida.var 1

# If the damage is greater than the stored item's durability, break it
execute if score $item_damage rida.var >= $item_max_damage rida.var run return run function rida:entity/player/break_item
# Otherwise, apply the damage to the stored item and get it back
execute store result block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:damage" int 1.0 run scoreboard players get $item_damage rida.var
item replace entity @s weapon.mainhand from block -30000000 0 1602 container.0