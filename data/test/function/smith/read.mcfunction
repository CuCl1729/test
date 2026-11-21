#> test:smith/read
# storage test: smith.<key>(樽から写した武器)の custom_data を、鍛冶台が扱う形にそろえる。
# 古い武器は、レア度(rare)を名前の色から、特殊素材の記録(test.specials)を効果から、
# 右クリックの技の一覧(test.weapon_actions)を1つ目の技(test.weapon_action と weapon[] の aoe_*)から作る
# @input
#   macro {key}
#       a / b
# @within
#   function test:smith/fuse
#   function test:smith/modify
$data modify storage test: smith.cd set from storage test: smith.$(key).components."minecraft:custom_data"
$data modify storage test: smith.name set from storage test: smith.$(key).components."minecraft:custom_name"
execute unless data storage test: smith.cd.rare run function test:smith/read_rare
execute unless data storage test: smith.cd.test run data modify storage test: smith.cd.test set value {}
execute unless data storage test: smith.cd.test.specials run function test:smith/read_specials
execute unless data storage test: smith.cd.test.weapon_actions if data storage test: smith.cd.test.weapon_action run function test:smith/read_actions
$data modify storage test: smith.$(key).components."minecraft:custom_data" set from storage test: smith.cd
