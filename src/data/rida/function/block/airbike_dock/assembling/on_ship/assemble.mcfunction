tag @s add rida.assembling_target

# Attach the display and get all the parts data
$execute as $(display) run function rida:block/airbike_dock/assembling/on_display/attach

# TODO: calculate & apply stats

tag @s remove rida.assembling_target
