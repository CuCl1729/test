#> test:smith/fuse_max
# 2本目(smith.bd)の方が大きければそちらにする
# @input
#   macro {key}
#       custom_data の数(level・max_level・rare・tier・magic_damage_bonus)
# @within function test:smith/fuse
$execute unless data storage test: smith.bd.$(key) run return 0
$execute unless data storage test: smith.cd.$(key) run return run data modify storage test: smith.cd.$(key) set from storage test: smith.bd.$(key)
$execute store result score #sm_a test.temporary run data get storage test: smith.cd.$(key) 100
$execute store result score #sm_b test.temporary run data get storage test: smith.bd.$(key) 100
$execute if score #sm_b test.temporary > #sm_a test.temporary run data modify storage test: smith.cd.$(key) set from storage test: smith.bd.$(key)
