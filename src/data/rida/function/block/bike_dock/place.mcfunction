
execute if block ~ ~ ~ furnace[facing=north] run data modify storage rida:temp block set value {orientation:"south",rotation:0}
execute if block ~ ~ ~ furnace[facing=south] run data modify storage rida:temp block set value {orientation:"north",rotation:180}
execute if block ~ ~ ~ furnace[facing=east] run data modify storage rida:temp block set value {orientation:"west",rotation:90}
execute if block ~ ~ ~ furnace[facing=west] run data modify storage rida:temp block set value {orientation:"east",rotation:-90}

data modify storage rida:temp block.data set from block ~ ~ ~
function rida:block/bike_dock/place_macro with storage rida:temp block
data modify block ~ ~ ~ {} merge from storage rida:temp block.data