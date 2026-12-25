#> test:enchant/craft/roll_add
# 初めてならレベル1で足し、もうあればレベルを1上げる(上限で止まる)
# @input
#   macro {id}
#       出たエンチャント
# @within function test:enchant/craft/roll_one
$execute unless data storage test: ench_work.list[{id:"$(id)"}] run return run data modify storage test: ench_work.list append value {id:"$(id)",lv:1}
$execute store result score #en_l test.temporary run data get storage test: ench_work.list[{id:"$(id)"}].lv
$execute store result score #en_m test.temporary run data get storage test: asset.enchant.$(id).max
execute if score #en_l test.temporary >= #en_m test.temporary run return 0
scoreboard players add #en_l test.temporary 1
$execute store result storage test: ench_work.list[{id:"$(id)"}].lv int 1 run scoreboard players get #en_l test.temporary
