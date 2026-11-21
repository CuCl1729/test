#> test:smith/fuse_value_max
# smith.e.value の方が大きければそちらにする
# @input
#   macro {path}
#       smith.cd の {type, value} の場所
# @within function test:smith/fuse_main_one
$execute store result score #sm_a test.temporary run data get storage test: smith.cd.$(path).value 100
execute store result score #sm_b test.temporary run data get storage test: smith.e.value 100
$execute if score #sm_b test.temporary > #sm_a test.temporary run data modify storage test: smith.cd.$(path).value set from storage test: smith.e.value
