#> test:spawn/summon
# 湧き場所のブロックの真ん中(整数の座標は x・z が真ん中に寄る)に敵を1体出し、湧き場所の番号とマップの印を付ける(test:spawn/mark)
# @input
#   macro {id, n, enemy, level, x, y, z, dim}
# @within function test:spawn/check
$data remove storage test: spawn_state.$(dim).$(id).ready_at
$execute unless data storage test: asset.enemy.$(enemy) run return 0
$execute in test:$(dim) positioned $(x) $(y) $(z) run function test:asset/enemy/spawn {id:"$(enemy)",level:$(level)}
$execute in test:$(dim) positioned $(x) $(y) $(z) as @e[tag=enemy,tag=!spawn_tagged,distance=..2,sort=nearest,limit=1] run function test:spawn/mark {n:$(n),dim:"$(dim)"}
