#> test:debug/menu/material_loop
# storage test: debug_work.material_queue の素材ごとに、素材の Dialog へボタンを足す
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu/material_loop
#   function test:debug/menu/page/material

execute unless data storage test: debug_work.material_queue[0] run return 0

data modify storage test: debug_work.material_arg set value {id:""}
data modify storage test: debug_work.material_arg.id set from storage test: debug_work.material_queue[0]
function test:debug/menu/material_button with storage test: debug_work.material_arg

data remove storage test: debug_work.material_queue[0]
function test:debug/menu/material_loop
