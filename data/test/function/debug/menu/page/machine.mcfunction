#> test:debug/menu/page/machine
# デバッグメニューの「機械」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"機械",actions:[]}
data modify storage test: debug_work.cmds set value []
data modify storage test: debug_work.casing_queue set from storage test: asset.casing_ids
function test:debug/menu/casing_loop
function test:debug/menu/btn {label:"搬入口×8",cmd:"function test:item/machine/give {id:port_in,count:8}"}
function test:debug/menu/btn {label:"搬出口×8",cmd:"function test:item/machine/give {id:port_out,count:8}"}
function test:debug/menu/btn {label:"ホッパー×16",cmd:"give @s minecraft:hopper 16"}
function test:debug/menu/btn {label:"レンチ",cmd:"function test:item/machine/give {id:wrench,count:1}"}
data modify storage test: debug_work.machine_queue set from storage test: asset.machine_ids
function test:debug/menu/machine_loop
function test:debug/menu/btn {label:"石炭×16",cmd:"give @s minecraft:coal 16"}
function test:debug/menu/btn_tip {label:"近くの機械の状態",cmd:"function test:debug/machine_status",tip:"形・燃料・処理中のもの"}
return run function test:debug/menu/show
