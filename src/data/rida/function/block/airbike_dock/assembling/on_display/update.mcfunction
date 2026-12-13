# We have to copy the entire "strings" array since we need to change a few indexes without replacing the whole array
data modify storage rida:temp assembling.strings set from entity @s item.components."minecraft:custom_model_data".strings
# Copy the models into the custom model data.
data modify storage rida:temp assembling.strings[0] set from storage rida:temp assembling.parts.nose
data modify storage rida:temp assembling.strings[1] set from storage rida:temp assembling.parts.body
data modify storage rida:temp assembling.strings[2] set from storage rida:temp assembling.parts.thruster
# Store the strings back into in the display's custom model data
data modify entity @s item.components."minecraft:custom_model_data".strings set from storage rida:temp assembling.strings