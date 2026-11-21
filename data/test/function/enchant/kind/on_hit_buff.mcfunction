#> test:enchant/kind/on_hit_buff
# 命中時のバフ・デバフ(test:enchant/compute から)。#en_lv = レベル。
#   buff: 当たった相手に付けるバフ / stacks: 段数 / chance: 1レベルあたりの確率(%。合計は100で止まる)
# @input
#   macro {chance, buff, stacks}
# @within function test:enchant/compute_kind
$scoreboard players set #en_v test.temporary $(chance)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
execute if score #en_v test.temporary matches 101.. run scoreboard players set #en_v test.temporary 100
$data modify storage test: ench_work.sum.buff append value {id:"$(buff)",stacks:$(stacks),chance:0}
execute store result storage test: ench_work.sum.buff[-1].chance int 1 run scoreboard players get #en_v test.temporary
