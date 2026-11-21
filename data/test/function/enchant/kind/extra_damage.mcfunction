#> test:enchant/kind/extra_damage
# 命中時の追加ダメージ(test:enchant/compute から)。#en_lv = レベル。
#   element: 属性(physics / fire / water / wood / metal / earth) / amount: 1レベルあたりのダメージ(内部の値。100で表示の1)
# @input
#   macro {amount, element}
# @within function test:enchant/compute_kind
$scoreboard players set #en_v test.temporary $(amount)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
$data modify storage test: ench_work.sum.extra append value {type:"$(element)",amount:0}
execute store result storage test: ench_work.sum.extra[-1].amount int 1 run scoreboard players get #en_v test.temporary
