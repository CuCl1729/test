#> test:altar/egg
# 祭壇のエッグを storage test: loot.item に作る。湧き場所のエッグに祭壇のidを足したもので、置き方と消し方も湧き場所と同じ
# @input
#   macro {id}
#       祭壇のid
# @within
#   function test:altar/give
#   function test:item/refresh/k/egg
$execute unless data storage test: asset.altar.$(id) run return run data remove storage test: loot.item
data modify storage test: altar_work.egg set value {level:1}
$data modify storage test: altar_work.egg.id set from storage test: asset.altar.$(id).enemy
function test:spawn/egg/build with storage test: altar_work.egg
$data modify storage test: loot.item.components.entity_data.data.altar set value "$(id)"
data modify storage test: loot.item.components."minecraft:custom_name" set value [{text:"",italic:false,color:"light_purple"}]
$data modify storage test: loot.item.components."minecraft:custom_name"[0].text set from storage test: asset.altar.$(id).name
$data modify storage test: loot.item.components."minecraft:custom_data".test.egg set value "altar:$(id)"
data remove storage test: loot.item.components."minecraft:custom_data".test.level
