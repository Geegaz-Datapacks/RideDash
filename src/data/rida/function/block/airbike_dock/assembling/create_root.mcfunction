# Create the ship's root & interaction
summon cat ~ ~ ~ {Tags:[rida.ship,rida.ship.assembling,smithed.ignore],variant:"rida:empty",Silent:1b,PersistenceRequired:1b,DeathLootTable:"",Sitting:1b,drop_chances:{head:2f},\
  attributes:[{id:"max_health",base:20},{id:"armor",base:20},{id:"movement_speed",base:0},{id:"scale",base:1.8},{id:"step_height",base:1.2},{id:"gravity",base:0.015},{id:"friction_modifier",base:0.0}],\
  data:{rida:{parts:{nose:"racer",body:"racer",thruster:"racer"},stats:{thrust:8,fuel:6,armor:6},dye:{},banner:{}}},\
  Passengers:[\
    {id:"minecraft:interaction",Tags:[rida.ship_interaction],width:1,height:1.5}]}