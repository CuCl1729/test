#> test:asset/magic/effect/heal
# @input
#   macro {ref, percent, flat, cost}
# @within function test:asset/magic/run
data modify storage test: magic.loot.status.effect append value "heal"

# 回復量 = 詠唱者のステータス ref × percent ÷ 100 + flat(test:magic/effect/amounts)
$data modify storage test: magic.loot.status.heal set value {ref:"$(ref)",percent:$(percent),flat:$(flat)}

$scoreboard players add #cost test.temporary $(cost)