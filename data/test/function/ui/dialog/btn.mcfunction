#> test:ui/dialog/btn
# 組み立て中の Dialog にボタンを足す。コマンドは storage test: ui_work.cmds に控え、ボタンは /trigger test.ui.dialog set <通し番号×1000+番号> を送る
# (権限の要るコマンドは送れず、古い画面のボタンは通し番号で見分ける)。文字や説明を付け替えるなら ui_work.dlg.actions[-1] を直す
# @context Dialog を開くプレイヤー
# @input
#   macro {label, cmd}
#       ボタンの文字 / 押したときに実行するコマンド(先頭の / なし。' を含まない。押した人として、その位置で実行する)
# @within
#   function test:aspect/**
#   function test:howto/**
#   function test:job/**
#   function test:magic/**
#   function test:research/**
#   function test:ui/**

$data modify storage test: ui_work.cmds append value {cmd:'$(cmd)'}
function test:ui/dialog/num
$data modify storage test: ui_work.btn.label set value "$(label)"
function test:ui/dialog/btn/add with storage test: ui_work.btn
