#> test:enchant/kind/radius
# 範囲+(test:enchant/compute から)。#en_lv = レベル。
#   blocks: 1レベルあたりに広がる範囲の半径(ブロック) /
#   targets: ターン制の戦闘で、1体を狙う攻撃が1レベルあたりに余分に当たる敵の数 /
#   rate: その余分な相手へのダメージの倍率(%。レベルによらない)
# @input
#   macro {blocks, targets, rate}
# @within function test:enchant/compute_kind
$scoreboard players set #en_v test.temporary $(blocks)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
scoreboard players operation #en_radius test.temporary += #en_v test.temporary
$scoreboard players set #en_v test.temporary $(targets)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
scoreboard players operation #en_targets test.temporary += #en_v test.temporary
$scoreboard players set #en_rate test.temporary $(rate)
