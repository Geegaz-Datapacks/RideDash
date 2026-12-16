# Get the banner data
data modify storage rida:temp interaction.banner.id set from block -30000000 0 1602 item.id
data modify storage rida:temp interaction.banner.patterns set from block -30000000 0 1602 item.components."minecraft:banner_patterns"
data modify entity @s data.rida.banner set from storage rida:temp interaction.banner

# Give the previous banner back
execute on vehicle at @s run loot spawn ~ ~1 ~ loot rida:technical/drop
# Store the new banner
execute on vehicle run item replace entity @s armor.head from block -30000000 0 1602 container.0 {type:"set_count",count:1}

# Apply the banner data to the model
data modify entity @s item.components."minecraft:custom_model_data".strings[4] set from storage rida:temp interaction.banner.id
data modify entity @s item.components."minecraft:banner_patterns" set from storage rida:temp interaction.banner.patterns

playsound minecraft:block.wood.place neutral @a[distance=..20]
return 2