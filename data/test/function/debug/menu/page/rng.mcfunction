#> test:debug/menu/page/rng
# デバッグメニューの「乱数」の Dialog。宣言(init/asset/debug/rng)ごとに今の状態をボタンにし、押すとその乱数の Dialog(test:debug/menu/rng_key)を開く
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu
#   function test:debug/menu/done
#   function test:debug/menu/rng_key_build

data modify storage test: debug_work.dlg set value {title:"乱数",actions:[]}
data modify storage test: debug_work.cmds set value []
data modify storage test: debug_work.rng_queue set from storage test: asset.debug.rng
function test:debug/menu/rng_loop
return run function test:debug/menu/show
