#> test:smith/write_mirror
# 1つ目の右クリックの技を test.weapon_action と weapon[] の aoe_angle・aoe_multiplier・aoe_mp_cost に写す
# @within function test:smith/write
data modify storage test: smith.cd.test.weapon_action set from storage test: smith.cd.test.weapon_actions[0].action
data modify storage test: smith.cd.test merge value {right_click:true,aoe_attack:1b}
execute unless data storage test: smith.cd.weapon run data modify storage test: smith.cd.weapon set value []
data remove storage test: smith.cd.weapon[{type:"aoe_angle"}]
data remove storage test: smith.cd.weapon[{type:"aoe_multiplier"}]
data remove storage test: smith.cd.weapon[{type:"aoe_mp_cost"}]
data modify storage test: smith.cd.weapon append value {type:"aoe_angle",value:0}
data modify storage test: smith.cd.weapon[-1].value set from storage test: smith.cd.test.weapon_actions[0].angle
data modify storage test: smith.cd.weapon append value {type:"aoe_multiplier",value:0}
data modify storage test: smith.cd.weapon[-1].value set from storage test: smith.cd.test.weapon_actions[0].multiplier
data modify storage test: smith.cd.weapon append value {type:"aoe_mp_cost",value:0}
data modify storage test: smith.cd.weapon[-1].value set from storage test: smith.cd.test.weapon_actions[0].cost
