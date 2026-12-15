#> test:debug/menu/page/log
# デバッグメニューの「ログ」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu
#   function test:debug/menu/done

data modify storage test: debug_work.dlg set value {title:"ログ",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/log_line {cat:"damage",label:"ダメージ計算"}
function test:debug/menu/log_line {cat:"battle",label:"戦闘の進行"}
return run function test:debug/menu/show
