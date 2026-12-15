#> test:debug/menu/page/state
# デバッグメニューの「状態の表示」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu
#   function test:debug/menu/done

data modify storage test: debug_work.dlg set value {title:"状態の表示",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn {label:"自分",cmd:"function test:debug/inspect/self"}
function test:debug/menu/btn_tip {label:"近くの対象",cmd:"function test:debug/inspect/nearest",tip:"16ブロック以内で最も近い、HPを持つプレイヤー以外"}
return run function test:debug/menu/show
