#> test:debug/menu/btn
# 組み立て中の Dialog (storage test: debug_work.dlg) にコマンドを実行するボタンを足す。コマンドは storage test: debug_work.cmds に控え、
# ボタン自体は /trigger test.ui.dialog.debug set <番号> を送る(権限の要るコマンドを直接送ると、クライアントが毎回確認の画面を出すため)
# @context メニューを開いたプレイヤー
# @input
#   macro {label, cmd}
#       ボタンの文字 / 実行するコマンド(先頭の / なし。' を含まない)
# @within function test:debug/**

$data modify storage test: debug_work.cmds append value {cmd:'$(cmd)'}
execute store result storage test: debug_work.btn.n int 1 run data get storage test: debug_work.cmds
$data modify storage test: debug_work.btn.label set value "$(label)"
function test:debug/menu/btn_add with storage test: debug_work.btn
