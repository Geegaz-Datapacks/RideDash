execute if block ~ ~ ~ furnace[facing=north] run data modify storage rida:temp block.rotation set value 180
execute if block ~ ~ ~ furnace[facing=south] run data modify storage rida:temp block.rotation set value 0
execute if block ~ ~ ~ furnace[facing=east] run data modify storage rida:temp block.rotation set value -90
execute if block ~ ~ ~ furnace[facing=west] run data modify storage rida:temp block.rotation set value 90

data modify storage rida:temp block.components set from block ~ ~ ~ components
setblock ~ ~ ~ crafter{lock:{components:{custom_data:{rida:{locked:true}}}}} replace
data modify block ~ ~ ~ components set from storage rida:temp block.components

function rida:block/airbike_dock/place_macro with storage rida:temp block