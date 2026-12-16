#> test:item/material/roll_drops
# data.material_drops({id,min,max}の一覧。1件が1回の抽選)の個数を rng/roll で決め、
# 1個以上のものを storage test: battle.temporary.material_hits に {id,count} で足す(test:battle/grant_reward が空にしてから呼ぶ)。
# 個数は敵のレベル(#drop_lv)で 1レベルごとに asset.config.enemy_drop_per_level % 増える(#drop_pct)
# @context 倒された敵
# @within function test:battle/grant_reward

execute store result score #drop_pct test.temporary run data get storage test: asset.config.enemy_drop_per_level
scoreboard players operation #drop_x test.temporary = #drop_lv test.temporary
scoreboard players remove #drop_x test.temporary 1
scoreboard players operation #drop_pct test.temporary *= #drop_x test.temporary
scoreboard players add #drop_pct test.temporary 100

data modify storage test: item_work.material_drop_queue set value []
data modify storage test: item_work.material_drop_queue set from entity @s data.material_drops
function test:item/material/roll_drops_loop
