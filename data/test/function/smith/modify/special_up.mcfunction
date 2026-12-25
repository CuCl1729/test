#> test:smith/modify/special_up
# レベルを1上げる(シートの上限に届いていれば断る)。
# 右クリックの技なら、その技の倍率に「レベルごとの成長」の multiplier を足す
# @input
#   macro {id}
#       もう持っている特殊素材
# @within function test:smith/modify/special
$execute store result score #sm_l test.temporary run data get storage test: smith.cd.test.specials[{id:"$(id)"}].lv
execute if data storage test: smith.sp.max store result score #sm_m test.temporary run data get storage test: smith.sp.max
execute if data storage test: smith.sp.max if score #sm_l test.temporary >= #sm_m test.temporary run return run function test:smith/refuse {msg:"これ以上上がらない"}
scoreboard players add #sm_l test.temporary 1
$execute store result storage test: smith.cd.test.specials[{id:"$(id)"}].lv int 1 run scoreboard players get #sm_l test.temporary
$execute if data storage test: smith.sp{trigger:"right_click"} if data storage test: smith.cd.test.weapon_actions[{special:"$(id)"}] run function test:smith/modify/action_grow {id:"$(id)"}
scoreboard players set #sm_ok test.temporary 1
