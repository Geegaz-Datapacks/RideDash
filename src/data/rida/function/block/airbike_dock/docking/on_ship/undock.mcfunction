# Enable movement again, but stop motion in case the ship was hit before
data merge entity @s {NoAI:false,Motion:[0f,0f,0f]}

tag @s remove rida.ship.docked