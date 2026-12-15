#> test:ui/dialog/btn
# 組み立て中の Dialog にボタンを足す。コマンドは storage test: ui_work.cmds に控え、ボタンは /trigger test.ui.dialog set <通し番号×1000+番号> を送る
# (権限の要るコマンドは送れず、古い画面のボタンは通し番号で見分ける)。文字や説明を付け替えるなら ui_work.dlg.actions[-1] を直す
# @context Dialog を開くプレイヤー
# @input
#   macro {label, cmd}
#       ボタンの文字 / 押したときに実行するコマンド(先頭の / なし。' を含まない。押した人として、その位置で実行する)
# @within
#   function test:job/**
#   function test:magic/**
#   function test:research/**
#   function test:ui/**

$data modify storage test: ui_work.cmds append value {cmd:'$(cmd)'}
execute store result score #ui_n test.temporary run data get storage test: ui_work.cmds
scoreboard players operation #ui_v test.temporary = @s test.ui.dialog.seq
scoreboard players operation #ui_v test.temporary *= #1000 test.constant
scoreboard players operation #ui_v test.temporary += #ui_n test.temporary
execute store result storage test: ui_work.btn.v int 1 run scoreboard players get #ui_v test.temporary
$data modify storage test: ui_work.btn.label set value "$(label)"
function test:ui/dialog/btn_add with storage test: ui_work.btn
