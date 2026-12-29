#> test:smith/fuse/special/one
# 武器の順番はどちらでもよく、必要な改造はどちらの武器に付いていてもよい。もう同じ特殊合成が付いているなら対象外
# @input
#   macro {id, a, b, need}
#       a, b: 武器の custom_data.test に含まれるはずの中身 / need: 必要な改造の素材
# @within function test:smith/fuse/special/find

$execute if data storage test: smith.cd.test.specials[{id:"$(id)"}] run return 0
$execute if data storage test: smith.bd.test.specials[{id:"$(id)"}] run return 0
scoreboard players set #sm_pair test.temporary 0
$execute if data storage test: smith.cd{test:$(a)} if data storage test: smith.bd{test:$(b)} run scoreboard players set #sm_pair test.temporary 1
$execute if data storage test: smith.cd{test:$(b)} if data storage test: smith.bd{test:$(a)} run scoreboard players set #sm_pair test.temporary 1
execute if score #sm_pair test.temporary matches 0 run return 0
$execute if data storage test: smith.cd.test.specials[{id:"$(need)"}] run return run data modify storage test: smith.fu set from storage test: smith.f
$execute if data storage test: smith.bd.test.specials[{id:"$(need)"}] run return run data modify storage test: smith.fu set from storage test: smith.f
data modify storage test: smith.hint set from storage test: smith.f.hint
