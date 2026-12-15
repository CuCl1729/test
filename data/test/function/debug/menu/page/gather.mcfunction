#> test:debug/menu/page/gather
# デバッグメニューの「採取」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"採取",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn_tip {label:"採取ポイントのエッグ全種",cmd:"function test:debug/give_gather_eggs",tip:"エッグは両マップに置く"}
function test:debug/menu/btn {label:"近くの採取ポイントを消す",cmd:"function test:debug/remove_gather"}
function test:debug/menu/btn {label:"採取の道具全種",cmd:"function test:debug/give_gather_tools"}
function test:debug/menu/btn {label:"近くの採取ポイント",cmd:"function test:debug/gather_status"}
function test:debug/menu/btn {label:"近くを今すぐ復活",cmd:"function test:debug/gather_respawn"}
function test:debug/menu/btn_tip {label:"ここの釣り場",cmd:"function test:debug/fishing_here",tip:"当てはまる行と中身"}
data modify storage test: debug_work.fish_pool_queue set from storage test: asset.fish_pool_ids
function test:debug/menu/fish_loop
return run function test:debug/menu/show
