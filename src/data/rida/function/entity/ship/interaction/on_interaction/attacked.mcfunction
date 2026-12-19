# Kill the ship if the player who hit it is in creative
execute on vehicle at @s if entity @p[tag=rida.attacked,gamemode=creative] run function rida:entity/ship/delete

data remove entity @s attack