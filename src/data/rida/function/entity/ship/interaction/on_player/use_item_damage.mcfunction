swing @s mainhand
execute if entity @s[gamemode=creative] run return fail

scoreboard players add $item_damage rida.var 1

# Break the item if needed and skip damaging it
execute if score $item_damage rida.var >= $item_max_damage rida.var run return run function rida:entity/ship/interaction/on_player/break_item
# Otherwise, just damage it
execute store result block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:damage" int 1.0 run scoreboard players get $item_damage rida.var
item replace entity @s weapon.mainhand from block -30000000 0 1602 container.0