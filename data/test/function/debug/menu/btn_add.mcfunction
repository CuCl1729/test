#> test:debug/menu/btn_add
# 控えたコマンドの番号を送るボタンを Dialog に足す
# @context メニューを開いたプレイヤー
# @input
#   macro {label, n}
#       ボタンの文字 / 控えたコマンドの番号(1から)
# @within
#   function test:debug/menu/btn
#   function test:debug/menu/btn_tip

$data modify storage test: debug_work.dlg.actions append value {label:"$(label)",action:{type:"run_command",command:"/trigger test.ui.dialog.debug set $(n)"}}
