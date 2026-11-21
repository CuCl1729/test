#> test:battle/action/weapon_skill/list_first
# 技の一覧を持たない武器の1つ目の技(test.weapon_action と weapon[] の aoe_*)を1件にする
# @within function test:battle/action/weapon_skill/list
data modify storage test: battle_ws.one set value {multiplier:100,angle:90,cost:0}
data modify storage test: battle_ws.one.action set from storage test: battle_ws.item.test.weapon_action
execute if data storage test: battle_ws.item.weapon[{type:"aoe_multiplier"}] store result storage test: battle_ws.one.multiplier int 1 run data get storage test: battle_ws.item.weapon[{type:"aoe_multiplier"}].value
execute if data storage test: battle_ws.item.weapon[{type:"aoe_angle"}] store result storage test: battle_ws.one.angle int 1 run data get storage test: battle_ws.item.weapon[{type:"aoe_angle"}].value
execute if data storage test: battle_ws.item.weapon[{type:"aoe_mp_cost"}] store result storage test: battle_ws.one.cost int 1 run data get storage test: battle_ws.item.weapon[{type:"aoe_mp_cost"}].value
data modify storage test: battle_ws.in append from storage test: battle_ws.one
