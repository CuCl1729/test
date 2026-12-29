#> test:item/refresh/k/egg
# エッグを custom_data.test.egg = "<種類>:<id>" から作り直す(machine / station / vein / gather / spawn / altar)
# @within function test:item/refresh/kind

data modify storage test: item_ref.a set value {}
data modify storage test: item_ref.p set string storage test: item_ref.d.test.egg 0 8
execute if data storage test: item_ref{p:"machine:"} run data modify storage test: item_ref.a.id set string storage test: item_ref.d.test.egg 8
execute if data storage test: item_ref{p:"machine:"} run function test:craft/custom/out/machine_egg with storage test: item_ref.a
execute if data storage test: item_ref{p:"station:"} run data modify storage test: item_ref.a.id set string storage test: item_ref.d.test.egg 8
execute if data storage test: item_ref{p:"station:"} run function test:craft/custom/out/station_egg with storage test: item_ref.a
data modify storage test: item_ref.p set string storage test: item_ref.d.test.egg 0 5
execute if data storage test: item_ref{p:"vein:"} run data modify storage test: item_ref.a.id set string storage test: item_ref.d.test.egg 5
execute if data storage test: item_ref{p:"vein:"} run function test:mine/egg/build with storage test: item_ref.a
data modify storage test: item_ref.p set string storage test: item_ref.d.test.egg 0 7
execute if data storage test: item_ref{p:"gather:"} run data modify storage test: item_ref.a.type set string storage test: item_ref.d.test.egg 7
execute if data storage test: item_ref{p:"gather:"} run function test:gather/egg/build with storage test: item_ref.a
data modify storage test: item_ref.p set string storage test: item_ref.d.test.egg 0 6
execute if data storage test: item_ref{p:"spawn:"} run data modify storage test: item_ref.a.id set string storage test: item_ref.d.test.egg 6
execute if data storage test: item_ref{p:"spawn:"} run data modify storage test: item_ref.a.level set value 1
execute if data storage test: item_ref{p:"spawn:"} if data storage test: item_ref.d.test.level run data modify storage test: item_ref.a.level set from storage test: item_ref.d.test.level
execute if data storage test: item_ref{p:"spawn:"} run function test:spawn/egg/build with storage test: item_ref.a
execute if data storage test: item_ref{p:"altar:"} run data modify storage test: item_ref.a.id set string storage test: item_ref.d.test.egg 6
execute if data storage test: item_ref{p:"altar:"} run function test:altar/egg with storage test: item_ref.a
execute unless data storage test: loot.item.id run return 0
# 機械・ステーションのエッグは out/* が付ける。ほかの3つも test:loot/give で渡すので同じ形にする
execute unless data storage test: loot.item.components."minecraft:tooltip_display" run function test:craft/custom/out/loot_style
return 1
