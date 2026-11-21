#> test:asset/magic/effect/dash
# @input
#   macro {distance, cost}
# @within function test:asset/magic/run
data modify storage test: magic.loot.status.effect append value "dash"

$data modify storage test: magic.loot.status.dash set value {distance:$(distance)}

$scoreboard players add #cost test.temporary $(cost)
