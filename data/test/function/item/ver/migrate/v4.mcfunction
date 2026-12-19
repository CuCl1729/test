#> test:item/ver/migrate/v4
# 版4: 魔法の回復が {power} から {ref, percent, flat}(詠唱者のステータス × % + 固定値)になった。
# 魔法アイテムと、防具の枠に入れた魔法の、どの段の回復も今の「魔法の数値」の値に置き換える。
# 絞り込み([{…}])の付いた道は、合うものが無いと作ってしまうので、あるときだけ書く
# @within function test:item/ver/migrate
execute if data storage test: loot.item.components."minecraft:custom_data".test.heal run data modify storage test: loot.item.components."minecraft:custom_data".test.heal set from storage test: asset.magic.effects[{id:"heal"}].params
execute if data storage test: loot.item.components."minecraft:custom_data".test.chain[{stage:{heal:{}}}] run data modify storage test: loot.item.components."minecraft:custom_data".test.chain[{stage:{heal:{}}}].stage.heal set from storage test: asset.magic.effects[{id:"heal"}].params
execute if data storage test: loot.item.components."minecraft:custom_data".equip.procs[{magic:{heal:{}}}] run data modify storage test: loot.item.components."minecraft:custom_data".equip.procs[{magic:{heal:{}}}].magic.heal set from storage test: asset.magic.effects[{id:"heal"}].params
execute if data storage test: loot.item.components."minecraft:custom_data".equip.procs[{magic:{chain:[{stage:{heal:{}}}]}}] run data modify storage test: loot.item.components."minecraft:custom_data".equip.procs[{magic:{chain:[{stage:{heal:{}}}]}}].magic.chain[{stage:{heal:{}}}].stage.heal set from storage test: asset.magic.effects[{id:"heal"}].params
