#> test:ui/dialog/show
# 組み立てた Dialog(storage test: ui_work.dlg)を開く。ui_work.dlg.back {label, cmd} があれば閉じるボタンをそれにし、無ければ「閉じる」で閉じるだけ
# 控えたコマンドと通し番号は、その人の分として oh_my_dat の test.ui に移す
# @context Dialog を開くプレイヤー
# @within
#   function test:aspect/**
#   function test:howto/**
#   function test:job/**
#   function test:magic/**
#   function test:research/**

execute if data storage test: ui_work.dlg.back run function test:ui/dialog/btn with storage test: ui_work.dlg.back
execute if data storage test: ui_work.dlg.back run data modify storage test: ui_work.dlg.exit_action set from storage test: ui_work.dlg.actions[-1]
execute if data storage test: ui_work.dlg.back run data remove storage test: ui_work.dlg.actions[-1]
execute unless data storage test: ui_work.dlg.exit_action run data modify storage test: ui_work.dlg.exit_action set value {label:"閉じる"}
data remove storage test: ui_work.dlg.back
# multi_action はボタンが1つも無いと開けないので、閉じるボタンだけの画面は notice で開く
execute unless data storage test: ui_work.dlg.actions[0] run data modify storage test: ui_work.dlg.action set from storage test: ui_work.dlg.exit_action
execute unless data storage test: ui_work.dlg.actions[0] run data modify storage test: ui_work.dlg.type set value "minecraft:notice"

function #oh_my_dat:please
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.ui set from storage test: ui_work.cmds
data modify storage test: ui_work.cmds set value []
scoreboard players enable @s test.ui.dialog
return run function test:ui/dialog/show/now with storage test: ui_work
