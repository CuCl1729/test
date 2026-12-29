#> test:smith/fuse/special/shot
# 通常攻撃と一緒に出る弾(smith.sp の魔法構成)を test.shot に作る。MPは使わない
# @within function test:smith/fuse/special/add

execute store result score #sm_ok test.temporary run function test:smith/modify/build_action
execute if score #sm_ok test.temporary matches 0 run return 0
data modify storage test: smith.act.cost set value 0
data modify storage test: smith.act.action.status.cost set value 0
data modify storage test: smith.cd.test.shot set from storage test: smith.act
