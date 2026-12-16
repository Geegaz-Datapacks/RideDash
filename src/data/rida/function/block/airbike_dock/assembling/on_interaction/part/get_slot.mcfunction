execute if items block -30000000 0 1602 container.0 *[custom_data~{rida:{part:{slot:"nose"}}}] run return 0
execute if items block -30000000 0 1602 container.0 *[custom_data~{rida:{part:{slot:"body"}}}] run return 1
execute if items block -30000000 0 1602 container.0 *[custom_data~{rida:{part:{slot:"thruster"}}}] run return 2
# If the part can be put in any slot, return the slot's own value
execute if items block -30000000 0 1602 container.0 *[custom_data~{rida:{part:{slot:"any"}}}] run return run scoreboard players get $slot rida.var

return -1