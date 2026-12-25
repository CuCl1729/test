#> test:smith/modify/action_grow
# その技の倍率に、レベル1つぶんの成長(smith.sp.growth.multiplier)を足す
# @input
#   macro {id}
#       右クリックの技の特殊素材
# @within function test:smith/modify/special_up
$execute store result score #sm_v test.temporary run data get storage test: smith.cd.test.weapon_actions[{special:"$(id)"}].multiplier
execute store result score #sm_g test.temporary run data get storage test: smith.sp.growth.multiplier
scoreboard players operation #sm_v test.temporary += #sm_g test.temporary
$execute store result storage test: smith.cd.test.weapon_actions[{special:"$(id)"}].multiplier int 1 run scoreboard players get #sm_v test.temporary
