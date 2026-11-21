#> test:smith/fuse_enchant_one
# 1本目に無ければ足し、あればレベルを合計して上限(asset.enchant.<id>.max)で止める
# @input
#   macro {id, lv}
#       2本目のエンチャント
# @within function test:smith/fuse_enchants_loop
$execute unless data storage test: smith.cd.test.enchants[{id:"$(id)"}] run return run data modify storage test: smith.cd.test.enchants append value {id:"$(id)",lv:$(lv)}
$execute store result score #sm_l test.temporary run data get storage test: smith.cd.test.enchants[{id:"$(id)"}].lv
$scoreboard players add #sm_l test.temporary $(lv)
$execute if data storage test: asset.enchant.$(id).max store result score #sm_m test.temporary run data get storage test: asset.enchant.$(id).max
$execute if data storage test: asset.enchant.$(id).max if score #sm_l test.temporary > #sm_m test.temporary run scoreboard players operation #sm_l test.temporary = #sm_m test.temporary
$execute store result storage test: smith.cd.test.enchants[{id:"$(id)"}].lv int 1 run scoreboard players get #sm_l test.temporary
