data modify storage rida:temp assembling.parts set value {nose:"",body:"",thruster:""}
data modify storage rida:temp assembling.flags set value [false,false,false]

# Get each part's model, which fails if the slot doesn't exist.
# Store the success of that operation into the flags
execute store success storage rida:temp assembling.flags[0] byte 1 run data modify storage rida:temp assembling.rida.parts.nose set from entity @n[type=item_display,tag=rida.assembling_display.nose,distance=..2,predicate=rida:technical/matches_id] data.rida.part.model
execute store success storage rida:temp assembling.flags[1] byte 1 run data modify storage rida:temp assembling.rida.parts.body set from entity @n[type=item_display,tag=rida.assembling_display.body,distance=..2,predicate=rida:technical/matches_id] data.rida.part.model
execute store success storage rida:temp assembling.flags[2] byte 1 run data modify storage rida:temp assembling.rida.parts.thruster set from entity @n[type=item_display,tag=rida.assembling_display.thruster,distance=..2,predicate=rida:technical/matches_id] data.rida.part.model

# Store the data in the dock
data modify entity @s data.rida.parts set from storage rida:temp assembling.parts
data modify entity @s item.components."minecraft:custom_model_data".flags set from storage rida:temp assembling.flags