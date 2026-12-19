# Kill the ship if the player who hit it is in creative
data remove storage rida:temp interaction
execute on attacker if entity @s[gamemode=creative] run data modify storage rida:temp interaction set value {creative:true}

execute if data storage rida:temp interaction.creative on vehicle unless predicate rida:technical/has_rider run function rida:entity/ship/kill

data remove entity @s attack