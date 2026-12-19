# Don't ride if there's already a rider or if the player is sneaking
execute if entity @s[tag=rida.ridden] run return fail
execute if entity @p[tag=rida.interacted,predicate=rida:input/is_sneak_pressed] run return fail

# Safeguard to not have too many riders at the same time
execute store result score $riders rida.var if entity @a[tag=rida.riding]
execute if score $riders rida.var >= #rida.MAX_RIDERS rida.var run return run title @p[tag=rida.interacted] actionbar {"translate":"message.rida.too_many_riders","fallback":"Too many riders - try again later"}

execute on passengers if entity @s[type=item_display,tag=rida.ship_display.seat] rotated as @s run rotate @p[tag=rida.interacted] ~ ~
ride @p[tag=rida.interacted] mount @s