#> test:aspect/need/pay/one
# @context 払うプレイヤー
# @input
#   macro {id}
#       相
# @within function test:aspect/need/pay/loop

$execute if score #asp_need test.aspect.$(id) matches 1.. run scoreboard players operation @s test.aspect.$(id) -= #asp_need test.aspect.$(id)
