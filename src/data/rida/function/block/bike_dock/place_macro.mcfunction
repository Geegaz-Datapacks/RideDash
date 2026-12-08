$setblock ~ ~ ~ hopper[facing=$(orientation)]{\
  TransferCooldown:1000,lock:{components:{custom_data:{rida:{locked:true}}}}} replace
$summon item_display ~ ~ ~ {Rotation:[$(rotation),0],\
  Tags:[rida.block,rida.bike_dock,smithed.entity,smithed.block],transformation:{translation:[0.0f,0.5f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[1.001f,1.001f,1.001f],right_rotation:[0.0f,0.0f,0.0f,1.0f]},item:{id:"barrier",components:{}}}