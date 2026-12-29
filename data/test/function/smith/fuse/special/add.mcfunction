#> test:smith/fuse/special/add
# 成り立った特殊合成(smith.fu)を特殊素材と同じ記録(test.specials)に足し、名前を専用のものにする。
# 効果は test:smith/write が記録から作るので、次の合成にも引き継がれる
# @input
#   macro {id, name}
# @within function test:smith/fuse

execute unless data storage test: smith.cd.test.specials run data modify storage test: smith.cd.test.specials set value []
$data modify storage test: smith.cd.test.specials append value {id:"$(id)",lv:1}
$data modify storage test: smith.a.components."minecraft:custom_name".text set value "$(name) "
$data modify storage test: smith.sp set from storage test: asset.action.materials[{id:"$(id)"}]
execute if data storage test: smith.sp{trigger:"shot"} run function test:smith/fuse/special/shot
