#> test:spawn/egg/build
# 敵の湧き場所のエッグを storage test: loot.item に作る(渡すのは test:spawn/egg/give、作り直しは test:item/refresh/k/egg)
# @input
#   macro {id, level}
#       敵のid / 出す敵のレベル
# @within
#   function test:altar/egg
#   function test:item/refresh/k/egg
#   function test:spawn/egg/give
data remove storage test: loot.item
data modify storage test: loot.item.id set value "minecraft:zombie_spawn_egg"
$data modify storage test: loot.item.components.entity_data set value {id:"armor_stand",Tags:["spawn_egg","summoned"],Marker:1b,Invisible:1b,data:{egg:"$(id)",level:$(level)}}
$data modify storage test: loot.item.components."minecraft:custom_name" set value [{text:"湧き: ",italic:false,color:"red"},{text:"Lv.$(level) ",italic:false,color:"white"},{text:"$(id)",italic:false,color:"white"}]
$execute if data storage test: asset.enemy.$(id).name run data modify storage test: loot.item.components."minecraft:custom_name"[2].text set from storage test: asset.enemy.$(id).name.text
data modify storage test: loot.item.components."minecraft:lore" set value [{text:"両マップに置く",italic:false,color:"gray"}]
$data modify storage test: loot.item.components."minecraft:custom_data" set value {test:{egg:"spawn:$(id)",level:$(level)}}
function test:item/ver/stamp
