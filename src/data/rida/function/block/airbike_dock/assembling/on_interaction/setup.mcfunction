tag @s add rida.airbike_dock_interaction
$tag @s add rida.airbike_dock_interaction.$(part)

data merge entity @s {height:2}
data modify entity @s data.rida.dock set from storage rida:temp dock.selector

# Store the selector for the current interaction
function gu:generate
$data modify storage rida:temp dock.assembling.interaction_$(part) set from storage gu:main out