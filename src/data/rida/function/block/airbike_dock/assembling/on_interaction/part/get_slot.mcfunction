execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 *[custom_data~{rida:{part:{slot:"nose"}}}] run return 0
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 *[custom_data~{rida:{part:{slot:"body"}}}] run return 1
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 *[custom_data~{rida:{part:{slot:"thruster"}}}] run return 2
# If the part can be put in any slot, return the slot's own value
execute if items entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 *[custom_data~{rida:{part:{slot:"any"}}}] run return run scoreboard players get $slot rida.var

return -1