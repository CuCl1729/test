#> test:asset/magic/effect/shield
# @input
#   macro {ref, percent, flat, duration, cost}
# @within function test:asset/magic/run
data modify storage test: magic.loot.status.effect append value "shield"

# シールド量 = 詠唱者のステータス ref × percent ÷ 100 + flat を duration 秒(test:magic/effect/amounts、test:shield/add)
$data modify storage test: magic.loot.status.shield set value {ref:"$(ref)",percent:$(percent),flat:$(flat),duration:$(duration)}

$scoreboard players add #cost test.temporary $(cost)