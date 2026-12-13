data modify storage rida:temp assembling.parts set value {nose:"",body:"",thruster:""}
data modify storage rida:temp assembling.flags set value [false,false,false]

# Get each part's model, which fails if the slot doesn't exist.
# Store the success of that operation into the flags
execute store success storage rida:temp assembling.flags[0] byte 1 run data modify storage rida:temp assembling.parts.nose set from storage rida:temp assembling.slots[{slot:0}].item.components."minecraft:custom_data".rida.part.model
execute store success storage rida:temp assembling.flags[1] byte 1 run data modify storage rida:temp assembling.parts.body set from storage rida:temp assembling.slots[{slot:1}].item.components."minecraft:custom_data".rida.part.model
execute store success storage rida:temp assembling.flags[2] byte 1 run data modify storage rida:temp assembling.parts.thruster set from storage rida:temp assembling.slots[{slot:2}].item.components."minecraft:custom_data".rida.part.model

# Store the parts and the flags in the dock's custom model data
data modify entity @s data.rida.parts set from storage rida:temp assembling.parts
data modify entity @s item.components."minecraft:custom_model_data".flags set from storage rida:temp assembling.flags

execute positioned ~ ~1 ~ as @n[type=item_display,tag=rida.airbike_dock_display,distance=..0.1,predicate=rida:technical/matches_id] run function rida:block/airbike_dock/assembling/on_display/update
