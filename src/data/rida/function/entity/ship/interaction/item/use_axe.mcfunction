# Skip if there's no banner to remove
execute unless data entity @s data.rida.banner run return fail

# Drop the banner
loot spawn ~ ~1 ~ loot rida:technical/slot/head
# Remove the banner from the ship
item replace entity @s armor.head with air
data remove entity @s data.rida.banner

# Remove the banner from the display
execute on passengers if entity @s[type=item_display,tag=rida.ship_display.seat] run function rida:entity/ship/interaction/on_display/remove_banner

playsound minecraft:block.wood.break neutral @a[distance=..40]

execute unless entity @p[tag=rida.interacted,gamemode=creative] run function rida:entity/ship/interaction/item/get_axe_damage
execute as @p[tag=rida.interacted] run function rida:entity/ship/interaction/on_player/use_item_damage

return 4