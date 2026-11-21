#> test:smith/fuse_substat_one
# 1本目に同じ種類があれば値の高い方を1件まるごと取り、無ければ4つ未満のときだけ足す
# @input
#   macro {type}
#       2本目のサブステ(smith.e)の種類
# @within function test:smith/fuse_substats_loop
$execute if data storage test: smith.cd.substatus[{type:"$(type)"}] store result score #sm_a test.temporary run data get storage test: smith.cd.substatus[{type:"$(type)"}].value 100
execute store result score #sm_b test.temporary run data get storage test: smith.e.value 100
$execute if data storage test: smith.cd.substatus[{type:"$(type)"}] if score #sm_b test.temporary > #sm_a test.temporary run data modify storage test: smith.cd.substatus[{type:"$(type)"}] set from storage test: smith.e
$execute if data storage test: smith.cd.substatus[{type:"$(type)"}] run return 0
execute if data storage test: smith.cd.substatus[3] run return 0
data modify storage test: smith.cd.substatus append from storage test: smith.e
