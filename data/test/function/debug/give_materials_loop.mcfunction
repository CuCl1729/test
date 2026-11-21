#> test:debug/give_materials_loop
# debug_work.give_queue のidの素材を1種類ずつ作って渡す
# @context プレイヤー
# @within
#   function test:debug/give_materials
#   function test:debug/give_materials_loop

execute unless data storage test: debug_work.give_queue[0] run return 0

data modify storage test: debug_work.give_arg.id set from storage test: debug_work.give_queue[0]
function test:debug/give_material with storage test: debug_work.give_arg

data remove storage test: debug_work.give_queue[0]
function test:debug/give_materials_loop
