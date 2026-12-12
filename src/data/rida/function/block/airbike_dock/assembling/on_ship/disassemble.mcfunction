# Detach the display from the ship and get its selector
execute on passengers if entity @s[type=item_display] run function rida:block/airbike_dock/assembling/on_display/detach

# Remove the ship's interaction
execute on passengers if entity @s[type=interaction] run kill @s
# Remove the ship's root
tp @s ~ -1000 ~
kill @s