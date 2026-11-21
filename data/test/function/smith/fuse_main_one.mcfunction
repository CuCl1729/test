#> test:smith/fuse_main_one
# @input
#   macro {key, extra, type}
#       smith.e(2本目の {type, value} 1件)を1本目に合わせる
# @within function test:smith/fuse_main_loop
$execute unless data storage test: smith.cd.$(key) run return run data modify storage test: smith.cd.$(key) set from storage test: smith.e
$execute if data storage test: smith.cd.$(key){type:"$(type)"} run return run function test:smith/fuse_value_max {path:"$(key)"}
$execute unless data storage test: smith.cd.$(extra) run data modify storage test: smith.cd.$(extra) set value []
$execute unless data storage test: smith.cd.$(extra)[{type:"$(type)"}] run return run data modify storage test: smith.cd.$(extra) append from storage test: smith.e
$execute store result score #sm_a test.temporary run data get storage test: smith.cd.$(extra)[{type:"$(type)"}].value 100
execute store result score #sm_b test.temporary run data get storage test: smith.e.value 100
$execute if score #sm_b test.temporary > #sm_a test.temporary run data modify storage test: smith.cd.$(extra)[{type:"$(type)"}].value set from storage test: smith.e.value
