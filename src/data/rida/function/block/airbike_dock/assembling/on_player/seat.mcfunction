# Store the player's item
execute on target run item replace entity 1af80582-f0f6-4ddd-b1c0-ccaf8beee947 container.0 from entity @s weapon.mainhand

item replace entity @s[gamemode=!creative] weapon.mainhand with air

swing @s mainhand
playsound item.armor.equip_iron player @a[distance=..40]
