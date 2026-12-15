#> test:debug/menu/link_make
# 控えたコマンドの番号を送るチャットのボタンを作る
# @input
#   macro {key, label, id}
#       置き場所の名前 / ボタンの文字 / 控えた番号
# @within function test:debug/menu/link

$data modify storage test: debug_work.link.$(key) set value {text:"$(label)",color:"aqua",click_event:{action:"run_command",command:"/trigger test.ui.dialog.debug set -$(id)"}}
