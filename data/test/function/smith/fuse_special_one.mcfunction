#> test:smith/fuse_special_one
# 1本目に無ければ足し、あればレベルを合計する(上限があればそこまで)
# @input
#   macro {id, lv}
#       2本目の特殊素材
# @within function test:smith/fuse_specials_loop
execute unless data storage test: smith.cd.test.specials run data modify storage test: smith.cd.test.specials set value []
$execute unless data storage test: smith.cd.test.specials[{id:"$(id)"}] run return run data modify storage test: smith.cd.test.specials append value {id:"$(id)",lv:$(lv)}
$execute store result score #sm_l test.temporary run data get storage test: smith.cd.test.specials[{id:"$(id)"}].lv
$scoreboard players add #sm_l test.temporary $(lv)
$execute if data storage test: asset.action.materials[{id:"$(id)"}].max store result score #sm_m test.temporary run data get storage test: asset.action.materials[{id:"$(id)"}].max
$execute if data storage test: asset.action.materials[{id:"$(id)"}].max if score #sm_l test.temporary > #sm_m test.temporary run scoreboard players operation #sm_l test.temporary = #sm_m test.temporary
$execute store result storage test: smith.cd.test.specials[{id:"$(id)"}].lv int 1 run scoreboard players get #sm_l test.temporary
