#> test:asset/magic/type/on_touch
# つなぎ: 持ち主以外のプレイヤーか敵が radius ブロック以内に来ると、前の段の設置物が起動して次の段を始める
# @input
#   macro {radius, cost}
# @within function test:asset/magic/run
$data modify storage test: magic.loot.link set value {radius:$(radius)}
$scoreboard players add #cost test.temporary $(cost)
