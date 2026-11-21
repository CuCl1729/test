#> test:enchant/kind/damage
# 威力+%(test:enchant/compute から)。@macro percent: 1レベルあたりの与ダメージ増加(%)。#en_lv = レベル
$scoreboard players set #en_v test.temporary $(percent)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
scoreboard players operation #en_dmg test.temporary += #en_v test.temporary
