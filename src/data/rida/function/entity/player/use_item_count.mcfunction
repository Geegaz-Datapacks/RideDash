swing @s mainhand
execute if entity @s[gamemode=creative] run return fail

# Remove 1 from the item's count
item modify entity @s weapon.mainhand {type:"set_count",add:true,count:-1}