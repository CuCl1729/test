#> test:asset/magic/effect/arc
# 連鎖: 投射の弾が敵に当たると、まだ当たっていない近くの敵へ跳ねる修飾子
#   count:  跳ねる回数
#   radius: 次の敵を探す距離(ブロック)
#   rate:   跳ねるたびにダメージに掛ける%(重なる)
# @input
#   macro {count, radius, rate, cost}
# @within function test:asset/magic/run
$data modify storage test: magic.loot.status.arc set value {count:$(count),radius:$(radius),rate:$(rate)}

$scoreboard players add #cost test.temporary $(cost)
