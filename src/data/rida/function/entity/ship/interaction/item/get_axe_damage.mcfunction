execute store result score $item_damage rida.var run data get block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:damage"

# Will only succeed if the axe has a custom max_damage component
execute store result score $item_max_damage rida.var run data get block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:max_damage"
execute if score $item_max_damage rida.var matches 1.. run return fail

# Otherwise get the max damage manually
execute if items block -30000000 0 1602 container.0 wooden_axe run return run scoreboard players set $item_max_damage rida.var 59
execute if items block -30000000 0 1602 container.0 stone_axe run return run scoreboard players set $item_max_damage rida.var 131
execute if items block -30000000 0 1602 container.0 copper_axe run return run scoreboard players set $item_max_damage rida.var 190
execute if items block -30000000 0 1602 container.0 iron_axe run return run scoreboard players set $item_max_damage rida.var 250
execute if items block -30000000 0 1602 container.0 golden_axe run return run scoreboard players set $item_max_damage rida.var 32
execute if items block -30000000 0 1602 container.0 diamond_axe run return run scoreboard players set $item_max_damage rida.var 1561
execute if items block -30000000 0 1602 container.0 netherite_axe run return run scoreboard players set $item_max_damage rida.var 2031