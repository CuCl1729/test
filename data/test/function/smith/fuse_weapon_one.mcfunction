#> test:smith/fuse_weapon_one
# smith.e の値を1本目に合わせる(名前が _cost で終わる費用は低い方、ほかは高い方)
# @input
#   macro {type}
#       性能の種類
# @within function test:smith/fuse_weapon_loop
$execute unless data storage test: smith.cd.weapon[{type:"$(type)"}] run return run data modify storage test: smith.cd.weapon append from storage test: smith.e
$execute store result score #sm_a test.temporary run data get storage test: smith.cd.weapon[{type:"$(type)"}].value 100
execute store result score #sm_b test.temporary run data get storage test: smith.e.value 100
scoreboard players set #sm_low test.temporary 0
execute if data storage test: smith.e{type:"aoe_mp_cost"} run scoreboard players set #sm_low test.temporary 1
$execute if score #sm_low test.temporary matches 0 if score #sm_b test.temporary > #sm_a test.temporary run data modify storage test: smith.cd.weapon[{type:"$(type)"}].value set from storage test: smith.e.value
$execute if score #sm_low test.temporary matches 1 if score #sm_b test.temporary < #sm_a test.temporary run data modify storage test: smith.cd.weapon[{type:"$(type)"}].value set from storage test: smith.e.value
