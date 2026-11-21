#> test:enchant/kind/mp
# MP消費−%(test:enchant/compute から)。@macro percent: 1レベルあたりの減り(%)。#en_lv = レベル
$scoreboard players set #en_v test.temporary $(percent)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
scoreboard players operation #en_mp test.temporary += #en_v test.temporary
