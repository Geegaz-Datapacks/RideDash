execute if block ~ ~ ~ furnace[facing=north] run data modify storage rida:temp block.rotation set value 180
execute if block ~ ~ ~ furnace[facing=south] run data modify storage rida:temp block.rotation set value 0
execute if block ~ ~ ~ furnace[facing=east] run data modify storage rida:temp block.rotation set value -90
execute if block ~ ~ ~ furnace[facing=west] run data modify storage rida:temp block.rotation set value 90

# Replace the base block by a crafter, but keep the custom components
data modify storage rida:temp block.components set from block ~ ~ ~ components
setblock ~ ~ ~ crafter{lock:{components:{custom_data:{rida:{locked:true}}}}} replace
data modify block ~ ~ ~ components set from storage rida:temp block.components

# Use the rotation data to summon the entity facing the right direction
function rida:block/airbike_dock/place_macro with storage rida:temp block

# Store the dock's selector for later use
execute positioned ~ ~0.5 ~ as @e[type=item_display,tag=rida.airbike_dock,distance=..0.1,limit=1] run function rida:entity/store_selector