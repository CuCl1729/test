#> test:ui/dialog/btn_add
# 値を送るボタンを Dialog に足す
# @context Dialog を開くプレイヤー
# @input
#   macro {label, v}
#       ボタンの文字 / 送る値
# @within function test:ui/dialog/btn

$data modify storage test: ui_work.dlg.actions append value {label:"$(label)",action:{type:"run_command",command:"/trigger test.ui.dialog set $(v)"}}
