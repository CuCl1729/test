#> test:enchant/craft/roll
# ench_work.target(weapon / magic)のエンチャントを抽選して ench_work.list = [{id, lv}] を作る。
# 付く数は定数の enchant_count_1〜3 の重み、種類は asset.enchant_pool.<target> の重み。同じものはレベルが上がる(上限まで)
# @within function test:enchant/craft
execute store result score #en_w1 test.temporary run data get storage test: asset.config.enchant_count_1
execute store result score #en_w2 test.temporary run data get storage test: asset.config.enchant_count_2
execute store result score #en_w3 test.temporary run data get storage test: asset.config.enchant_count_3
scoreboard players operation #en_w2 test.temporary += #en_w1 test.temporary
scoreboard players operation #en_w3 test.temporary += #en_w2 test.temporary
execute store result storage test: ench_work.count_max int 1 run scoreboard players get #en_w3 test.temporary
function test:enchant/craft/roll_count with storage test: ench_work
scoreboard players set #en_n test.temporary 3
execute if score #en_r test.temporary <= #en_w2 test.temporary run scoreboard players set #en_n test.temporary 2
execute if score #en_r test.temporary <= #en_w1 test.temporary run scoreboard players set #en_n test.temporary 1

data modify storage test: ench_work.list set value []
function test:enchant/craft/roll_pool with storage test: ench_work
function test:enchant/craft/roll_loop
