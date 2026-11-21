#> test:enchant/kind/range
# 射程+(test:enchant/compute から)。@macro ticks: 1レベルあたりに伸びる弾の射程(飛ぶtick数。ビームは同じ値で長さが伸びる)。#en_lv = レベル
$scoreboard players set #en_v test.temporary $(ticks)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
scoreboard players operation #en_range test.temporary += #en_v test.temporary
