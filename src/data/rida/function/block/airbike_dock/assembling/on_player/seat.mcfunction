# Store the player's item
execute on target run item replace block -30000000 0 1602 container.0 from entity @s weapon.mainhand

item replace entity @s[gamemode=!creative] weapon.mainhand with air

swing @s mainhand
playsound item.armor.equip_iron player @a[distance=..40]
