#> test:ui/dialog/cmd
# 組み立て中の Dialog に、ボタンを足さずにコマンドを控える(本文の押せる文字に使う)。
# 押したときの動き(click_event。/trigger test.ui.dialog set <通し番号×1000+番号>)を storage test: ui_work.click に置く
# @context Dialog を開くプレイヤー
# @input
#   macro {cmd}
#       押したときにそのプレイヤーとして実行するコマンド
# @within
#   function test:magic/table/elements/btn
#   function test:magic/table/filter/kind_btn
#   function test:magic/table/filter/list

$data modify storage test: ui_work.cmds append value {cmd:'$(cmd)'}
function test:ui/dialog/num
function test:ui/dialog/click with storage test: ui_work.btn
