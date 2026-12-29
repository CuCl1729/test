#> test:smith/write/hit
# 命中時のものなら、段数・確率に「レベルごとの成長」×(レベル−1)を足して
# test.buff_on_hit に1件足す(確率は100で止まる)。今のシートの定義から作る
# @input
#   macro {id, lv}
#       特殊素材とレベル
# @within function test:smith/write/hits_loop
$execute unless data storage test: asset.action.materials[{id:"$(id)",trigger:"on_hit"}].buff run return 0
$data modify storage test: smith.h set from storage test: asset.action.materials[{id:"$(id)"}]
$scoreboard players set #sm_l test.temporary $(lv)
scoreboard players remove #sm_l test.temporary 1
execute store result score #sm_s test.temporary run data get storage test: smith.h.buff.stacks
execute store result score #sm_g test.temporary run data get storage test: smith.h.growth.stacks
scoreboard players operation #sm_g test.temporary *= #sm_l test.temporary
scoreboard players operation #sm_s test.temporary += #sm_g test.temporary
execute store result score #sm_c test.temporary run data get storage test: smith.h.buff.chance
execute store result score #sm_g test.temporary run data get storage test: smith.h.growth.chance
scoreboard players operation #sm_g test.temporary *= #sm_l test.temporary
scoreboard players operation #sm_c test.temporary += #sm_g test.temporary
execute if score #sm_c test.temporary matches 101.. run scoreboard players set #sm_c test.temporary 100
data modify storage test: smith.hb set from storage test: smith.h.buff
execute store result storage test: smith.hb.stacks int 1 run scoreboard players get #sm_s test.temporary
execute store result storage test: smith.hb.chance int 1 run scoreboard players get #sm_c test.temporary
execute unless data storage test: smith.cd.test.buff_on_hit run data modify storage test: smith.cd.test.buff_on_hit set value []
data modify storage test: smith.cd.test.buff_on_hit append from storage test: smith.hb
