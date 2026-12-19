swing @s mainhand
execute if entity @s[gamemode=creative] run return fail

item modify entity @s weapon.mainhand {type:"set_count",add:true,count:-1}