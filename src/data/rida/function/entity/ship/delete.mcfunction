# Kill passengers selectively (in case there is a rider)
execute on passengers if entity @s[type=item_display] run kill @s
execute on passengers if entity @s[type=interaction] run kill @s

playsound block.stone.break neutral @a[distance=..40]

tp @s ~ -1000 ~
kill @s