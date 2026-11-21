#> test:battle/action/weapon_skill/list_legacy
# 技の状態を持たない古い範囲攻撃の武器(aoe_attack と weapon[] の aoe_*)を1件にする。技は扇の範囲(物理)で、
# 発動するときに test:action/weapon/use と同じ形の状態を作る
# @within function test:battle/action/weapon_skill/list
data modify storage test: battle_ws.one set value {legacy:1b,multiplier:100,angle:90,cost:0}
execute if data storage test: battle_ws.item.weapon[{type:"aoe_multiplier"}] store result storage test: battle_ws.one.multiplier int 1 run data get storage test: battle_ws.item.weapon[{type:"aoe_multiplier"}].value
execute if data storage test: battle_ws.item.weapon[{type:"aoe_angle"}] store result storage test: battle_ws.one.angle int 1 run data get storage test: battle_ws.item.weapon[{type:"aoe_angle"}].value
execute if data storage test: battle_ws.item.weapon[{type:"aoe_mp_cost"}] store result storage test: battle_ws.one.cost int 1 run data get storage test: battle_ws.item.weapon[{type:"aoe_mp_cost"}].value
data modify storage test: battle_ws.in append from storage test: battle_ws.one
