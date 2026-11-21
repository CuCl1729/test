#> test:smith/fuse_name
# 名前を「1本目の名前・2本目の名前」にし、色を合わせたレア度の色にする(3 水色・4 紫・5 金)。
# レベルの部分(extra)は1本目の形のまま、test:smith/write が合わせたレベルで書き直す
# @within function test:smith/fuse
data modify storage test: smith.nm set value {a:"",b:""}
data modify storage test: smith.nm.a set string storage test: smith.a.components."minecraft:custom_name".text 0 -1
data modify storage test: smith.nm.b set from storage test: smith.b.components."minecraft:custom_name".text
function test:smith/fuse_name_set with storage test: smith.nm
execute if data storage test: smith.cd{rare:3} run data modify storage test: smith.a.components."minecraft:custom_name".color set value "dark_aqua"
execute if data storage test: smith.cd{rare:4} run data modify storage test: smith.a.components."minecraft:custom_name".color set value "dark_purple"
execute if data storage test: smith.cd{rare:5} run data modify storage test: smith.a.components."minecraft:custom_name".color set value "gold"
