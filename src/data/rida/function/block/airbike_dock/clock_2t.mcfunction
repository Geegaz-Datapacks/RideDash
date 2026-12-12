execute unless block ~ ~ ~ crafter run function rida:block/airbike_dock/break

# Check the redstone status of the block and start/stop assembling if needed
execute if entity @s[tag=!rida.airbike_dock.powered] if block ~ ~ ~ crafter[triggered=true] run function rida:block/airbike_dock/power_on
execute if entity @s[tag=rida.airbike_dock.powered] if block ~ ~ ~ crafter[triggered=false] run function rida:block/airbike_dock/power_off

execute if block ~1 ~ ~ hopper[facing=west] run data modify block ~1 ~ ~ TransferCooldown set value 20
execute if block ~-1 ~ ~ hopper[facing=east] run data modify block ~-1 ~ ~ TransferCooldown set value 20
execute if block ~ ~1 ~ hopper[facing=down] run data modify block ~ ~1 ~ TransferCooldown set value 20
execute if block ~ ~ ~1 hopper[facing=north] run data modify block ~ ~ ~1 TransferCooldown set value 20
execute if block ~ ~ ~-1 hopper[facing=south] run data modify block ~ ~ ~-1 TransferCooldown set value 20
