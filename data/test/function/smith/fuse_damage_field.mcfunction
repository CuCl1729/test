#> test:smith/fuse_damage_field
# 2本目の方が大きければ(1本目に無ければそのまま)写す
# @input
#   macro {el, f}
#       属性と項目
# @within function test:smith/fuse_damage_el
$execute unless data storage test: smith.bd.damage.$(el).$(f) run return 0
$execute unless data storage test: smith.cd.damage.$(el).$(f) run return run data modify storage test: smith.cd.damage.$(el).$(f) set from storage test: smith.bd.damage.$(el).$(f)
$execute store result score #sm_a test.temporary run data get storage test: smith.cd.damage.$(el).$(f) 100
$execute store result score #sm_b test.temporary run data get storage test: smith.bd.damage.$(el).$(f) 100
$execute if score #sm_b test.temporary > #sm_a test.temporary run data modify storage test: smith.cd.damage.$(el).$(f) set from storage test: smith.bd.damage.$(el).$(f)
