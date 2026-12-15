#> test:debug/menu/page/mine
# デバッグメニューの「採掘」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"採掘",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn_tip {label:"ツルハシ全種",cmd:"function test:debug/give_pickaxes",tip:"アドベンチャーモードで鉱山の鉱石だけ掘れる"}
function test:debug/menu/btn_tip {label:"原石全種",cmd:"function test:debug/give_ores",tip:"全種類×レア度1〜5を10個ずつ"}
function test:debug/menu/btn_tip {label:"鉱山リセット",cmd:"function test:debug/reset_mine",tip:"今いる鉱山を、間隔を無視して元に戻す"}
function test:debug/menu/btn {label:"鉱山の状態",cmd:"function test:debug/mine_status"}
function test:debug/menu/btn_tip {label:"鉱山を読み込む",cmd:"function test:debug/mine_load {mode:add}",tip:"両マップで forceload。鉱脈を置く・消す・調べる前に"}
function test:debug/menu/btn {label:"読み込みをやめる",cmd:"function test:debug/mine_load {mode:remove}"}
function test:debug/menu/btn_tip {label:"鉱脈のずれを調べる",cmd:"function test:debug/check_veins",tip:"片方のマップにだけある鉱脈など"}
function test:debug/menu/btn {label:"近くの鉱脈を消す",cmd:"function test:debug/remove_vein"}
function test:debug/menu/btn {label:"鉱脈の名前を表示",cmd:"function test:debug/show_veins {visible:1b}"}
function test:debug/menu/btn {label:"鉱脈の名前を隠す",cmd:"function test:debug/show_veins {visible:0b}"}
data modify storage test: debug_work.vein_queue set from storage test: asset.vein_ids
function test:debug/menu/vein_loop
return run function test:debug/menu/show
