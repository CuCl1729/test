#> test:smith/modify/special_action
# 右クリックの特殊素材(smith.sp)の技を、工房と同じ作り方(test:action/material/right_click)で空の武器の上に作り、
# できた技(weapon_action と aoe_angle・aoe_multiplier・aoe_mp_cost)を smith.cd.test.weapon_actions に1つ足す。成功で1
# @within function test:smith/modify/special
data modify storage test: smith.keep set from storage test: loot.item
data modify storage test: loot.item set value {components:{"minecraft:custom_data":{test:{},weapon:[]}}}
scoreboard players set #material_invalid test.temporary 0
function test:action/material/right_click with storage test: smith.sp
execute if score #material_invalid test.temporary matches 1 run data modify storage test: loot.item set from storage test: smith.keep
execute if score #material_invalid test.temporary matches 1 run return 0
data modify storage test: smith.act set value {multiplier:100,angle:90,cost:0}
data modify storage test: smith.act.special set from storage test: smith.sp.id
data modify storage test: smith.act.action set from storage test: loot.item.components."minecraft:custom_data".test.weapon_action
data modify storage test: smith.act.multiplier set from storage test: loot.item.components."minecraft:custom_data".weapon[{type:"aoe_multiplier"}].value
data modify storage test: smith.act.angle set from storage test: loot.item.components."minecraft:custom_data".weapon[{type:"aoe_angle"}].value
data modify storage test: smith.act.cost set from storage test: loot.item.components."minecraft:custom_data".weapon[{type:"aoe_mp_cost"}].value
data modify storage test: loot.item set from storage test: smith.keep
execute unless data storage test: smith.cd.test.weapon_actions run data modify storage test: smith.cd.test.weapon_actions set value []
data modify storage test: smith.cd.test.weapon_actions append from storage test: smith.act
return 1
