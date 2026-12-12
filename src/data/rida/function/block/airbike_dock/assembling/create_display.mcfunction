# Create the ship's display
summon item_display ~ ~1 ~ {Tags:[rida.ship,rida.ship.display],Rotation:[0f,0f],view_range:2.0,width:3,height:2,teleport_duration:3,interpolation_duration:5,item_display:"head",\
  item:{id:"minecraft:barrel",components:{"minecraft:item_model":"rida:ship","minecraft:custom_model_data":{strings:["","","","",""]},container:[]}},\
  data:{rida:{dye:{},banner:{}}}}