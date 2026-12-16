#> test:ui/dialog/click
# 値を送る click_event を storage test: ui_work.click に置く
# @context Dialog を開くプレイヤー
# @input
#   macro {v}
#       送る値
# @within function test:ui/dialog/cmd

$data modify storage test: ui_work.click set value {action:"run_command",command:"/trigger test.ui.dialog set $(v)"}
