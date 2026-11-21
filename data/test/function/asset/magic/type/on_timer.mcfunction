#> test:asset/magic/type/on_timer
# つなぎ: 置いてから seconds 秒で、前の段の設置物が起動して次の段を始める
# @input
#   macro {seconds, cost}
# @within function test:asset/magic/run
$data modify storage test: magic.loot.link set value {seconds:$(seconds)}
$scoreboard players add #cost test.temporary $(cost)
