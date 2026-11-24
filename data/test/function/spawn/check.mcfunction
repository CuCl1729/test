#> test:spawn/check
# 1つの湧き場所の1つのマップ。読み込まれていなければ何もしない。出した敵が生きていれば(戦闘で test:arena にいても)待つ。
# いなくなったと気付いた所から復活時間を数え、たったら近くに誰もいないときだけ出す
# @input
#   macro {id, n, enemy, x, y, z, dim}
# @within function test:spawn/point
$execute in test:$(dim) unless loaded $(x) $(y) $(z) run return 0
$execute if entity @e[tag=spawn_$(dim),scores={test.spawn.point=$(n)}] run return run data remove storage test: spawn_state.$(dim).$(id).ready_at
$execute unless data storage test: spawn_state.$(dim).$(id).ready_at run return run function test:spawn/wait with storage test: spawn_work.p
$execute store result score #spawn_ready test.temporary run data get storage test: spawn_state.$(dim).$(id).ready_at
execute if score #spawn_now test.temporary < #spawn_ready test.temporary run return 0
$execute in test:$(dim) positioned $(x) $(y) $(z) if entity @a[distance=..16] run return 0
function test:spawn/summon with storage test: spawn_work.p
