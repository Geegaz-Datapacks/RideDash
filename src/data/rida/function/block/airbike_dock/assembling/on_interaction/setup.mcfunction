data merge entity @s {width:0.625}

tag @s add rida.assembling_interaction
$tag @s add rida.assembling_interaction.$(part)
$data modify entity @s data.rida.slot set value $(part)

# Store the parent dock's id
scoreboard players operation @s rida.id = $id rida.var
