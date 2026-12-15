#> test:debug/menu/btn_tip
# test:debug/menu/btn と同じボタンに、ポインタを重ねたときの説明を付けて足す
# @context メニューを開いたプレイヤー
# @input
#   macro {label, cmd, tip}
#       ボタンの文字 / 実行するコマンド(先頭の / なし。' を含まない) / 説明
# @within function test:debug/**

$data modify storage test: debug_work.cmds append value {cmd:'$(cmd)'}
execute store result storage test: debug_work.btn.n int 1 run data get storage test: debug_work.cmds
$data modify storage test: debug_work.btn.label set value "$(label)"
function test:debug/menu/btn_add with storage test: debug_work.btn
$data modify storage test: debug_work.dlg.actions[-1].tooltip set value "$(tip)"
