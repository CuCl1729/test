#> test:smith/modify/special_action
# 右クリックの特殊素材(smith.sp)の技を作り、smith.cd.test.weapon_actions に1つ足す。成功で1
# @within function test:smith/modify/special

execute store result score #sm_act test.temporary run function test:smith/modify/build_action
execute if score #sm_act test.temporary matches 0 run return 0
execute unless data storage test: smith.cd.test.weapon_actions run data modify storage test: smith.cd.test.weapon_actions set value []
data modify storage test: smith.cd.test.weapon_actions append from storage test: smith.act
return 1
