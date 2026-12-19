# Get the banner data
data modify storage rida:temp interaction.banner.id set from block -30000000 0 1602 Items[{Slot:0b}].id
data modify storage rida:temp interaction.banner.patterns set from block -30000000 0 1602 Items[{Slot:0b}].components."minecraft:banner_patterns"

# Drop the previous banner
loot spawn ~ ~1 ~ loot rida:technical/slot/head
# Store the new banner in the ship
item replace entity @s armor.head from block -30000000 0 1602 container.0 {type:"set_count",count:1}
data modify entity @s data.rida.banner set from storage rida:temp interaction.banner

# Apply the banner to the display - we need an intermediary step to make sure the only string in the custom model data is the banner's id
data modify storage rida:temp interaction.cmd.strings append from storage rida:temp interaction.banner.id
execute on passengers if entity @s[type=item_display,tag=rida.ship_display.seat] run function rida:entity/ship/interaction/on_display/add_banner

playsound minecraft:block.wood.place neutral @a[distance=..40]

execute as @p[tag=rida.interacted] run function rida:entity/ship/interaction/on_player/use_item_count

return 3