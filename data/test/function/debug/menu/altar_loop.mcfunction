#> test:debug/menu/altar_loop
# debug_work.altar_queue(asset.altar_ids のコピー)を1件ずつ、エッグのボタンにして出す
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu/altar_loop
#   function test:debug/menu/page/enemy
execute unless data storage test: debug_work.altar_queue[0] run return 0
data modify storage test: debug_work.altar_arg set value {}
data modify storage test: debug_work.altar_arg.id set from storage test: debug_work.altar_queue[0]
function test:debug/menu/altar_button with storage test: debug_work.altar_arg
data remove storage test: debug_work.altar_queue[0]
function test:debug/menu/altar_loop
