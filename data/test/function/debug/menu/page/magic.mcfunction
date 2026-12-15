#> test:debug/menu/page/magic
# デバッグメニューの「魔法」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"魔法",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn {label:"組み合わせ一覧",cmd:"function test:debug/combo_list"}
function test:debug/menu/btn {label:"近くの持続物",cmd:"function test:debug/cont_status"}
function test:debug/menu/btn {label:"持続物を全部消す",cmd:"function test:debug/cont_clear"}
return run function test:debug/menu/show
