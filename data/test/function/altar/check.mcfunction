#> test:altar/check
# 1つの祭壇の1つのマップ。近く(32)に人がいれば円を描き、呼んだ敵がいなければ(戦闘で test:arena にいる間も待つ)捧げ物を見る
# @input
#   macro {n, x, y, z, dim}
# @within function test:altar/point
$execute in test:$(dim) unless loaded $(x) $(y) $(z) run return 0
$execute in test:$(dim) positioned $(x) $(y) $(z) unless entity @a[distance=..32] run return 0
$execute in test:$(dim) positioned $(x) $(y) $(z) run function test:altar/draw
$execute if entity @e[tag=spawn_$(dim),scores={test.spawn.point=$(n)}] run return 0
$execute in test:$(dim) positioned $(x) $(y) $(z) run function test:altar/offer with storage test: spawn_work.p
