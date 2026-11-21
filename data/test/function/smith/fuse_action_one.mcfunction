#> test:smith/fuse_action_one
# 1本目に同じ特殊素材の技があれば、倍率だけ高い方にする。無ければ技を足す
# @input
#   macro {special}
#       2本目の技の特殊素材
# @within function test:smith/fuse_actions_loop
$execute unless data storage test: smith.cd.test.weapon_actions[{special:"$(special)"}] run return run data modify storage test: smith.cd.test.weapon_actions append from storage test: smith.e
$execute store result score #sm_a test.temporary run data get storage test: smith.cd.test.weapon_actions[{special:"$(special)"}].multiplier
execute store result score #sm_b test.temporary run data get storage test: smith.e.multiplier
$execute if score #sm_b test.temporary > #sm_a test.temporary run data modify storage test: smith.cd.test.weapon_actions[{special:"$(special)"}].multiplier set from storage test: smith.e.multiplier
