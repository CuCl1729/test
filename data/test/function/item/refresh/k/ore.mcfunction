#> test:item/refresh/k/ore
# 原石を custom_data.test.ore = {kind, rare, stage?} から作り直す
# @within function test:item/refresh/kind

data modify storage test: item_ref.a set value {id:"",rare:1,stage:0}
data modify storage test: item_ref.a.id set from storage test: item_ref.d.test.ore.kind
data modify storage test: item_ref.a.rare set from storage test: item_ref.d.test.ore.rare
execute if data storage test: item_ref.d.test.ore.stage run data modify storage test: item_ref.a.stage set from storage test: item_ref.d.test.ore.stage
function test:item/ore/build with storage test: item_ref.a
return run execute if data storage test: loot.item.id
