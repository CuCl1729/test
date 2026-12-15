#> test:mine/egg/build
# 鉱脈のエッグを storage test: loot.item に作る(渡すのは test:mine/egg/give、作り直しは test:item/refresh/k/egg)
# @input
#   macro {id}
#       鉱脈のid
# @within
#   function test:item/refresh/k/egg
#   function test:mine/egg/give
data remove storage test: loot.item
data modify storage test: loot.item.id set value "minecraft:silverfish_spawn_egg"
$data modify storage test: loot.item.components.entity_data set value {id:"armor_stand",Tags:["vein_egg","summoned"],Marker:1b,Invisible:1b,data:{egg:"$(id)"}}
data modify storage test: loot.item.components."minecraft:custom_name" set value [{text:"鉱脈: ",italic:false,color:"gold"},{text:"",italic:false,color:"white"}]
$function test:mine/egg/name with storage test: asset.vein.$(id)
data modify storage test: loot.item.components."minecraft:lore" set value [{text:"両マップに置く",italic:false,color:"gray"}]
$data modify storage test: loot.item.components."minecraft:custom_data" set value {test:{egg:"vein:$(id)"}}
function test:item/ver/stamp
