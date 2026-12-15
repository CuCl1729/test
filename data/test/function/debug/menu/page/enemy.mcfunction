#> test:debug/menu/page/enemy
# デバッグメニューの「敵」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"敵",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn_tip {label:"近くの湧き場所を消す",cmd:"function test:debug/remove_spawn",tip:"エッグは両マップに置く"}
data modify storage test: debug_work.enemy_queue set from storage test: asset.enemy_ids
function test:debug/menu/enemy_loop
return run function test:debug/menu/show
