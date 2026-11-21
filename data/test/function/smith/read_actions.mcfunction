#> test:smith/read_actions
# 技の一覧を持たない古い武器は、1つ目の技(test.weapon_action と weapon[] の aoe_angle・aoe_multiplier・aoe_mp_cost)から一覧を作る
# @within function test:smith/read
data modify storage test: smith.act set value {multiplier:100,angle:90,cost:0}
data modify storage test: smith.act.action set from storage test: smith.cd.test.weapon_action
execute if data storage test: smith.cd.weapon[{type:"aoe_multiplier"}] store result storage test: smith.act.multiplier int 1 run data get storage test: smith.cd.weapon[{type:"aoe_multiplier"}].value
execute if data storage test: smith.cd.weapon[{type:"aoe_angle"}] store result storage test: smith.act.angle int 1 run data get storage test: smith.cd.weapon[{type:"aoe_angle"}].value
execute if data storage test: smith.cd.weapon[{type:"aoe_mp_cost"}] store result storage test: smith.act.cost int 1 run data get storage test: smith.cd.weapon[{type:"aoe_mp_cost"}].value
execute if data storage test: smith.cd.test.weapon_action.recipe run function test:smith/read_action_special with storage test: smith.cd.test.weapon_action
data modify storage test: smith.cd.test.weapon_actions set value []
data modify storage test: smith.cd.test.weapon_actions append from storage test: smith.act
