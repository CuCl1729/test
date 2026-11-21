#> test:debug/menu/enemy_loop
# debug_work.enemy_queue(asset.enemy_ids のコピー)を1件ずつ、召喚ボタンにして出す
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu/enemy_loop
#   function test:debug/menu/page/enemy

execute unless data storage test: debug_work.enemy_queue[0] run return 0

data modify storage test: debug_work.enemy_arg set value {}
data modify storage test: debug_work.enemy_arg.id set from storage test: debug_work.enemy_queue[0]
function test:debug/menu/enemy_button with storage test: debug_work.enemy_arg

data remove storage test: debug_work.enemy_queue[0]
function test:debug/menu/enemy_loop
