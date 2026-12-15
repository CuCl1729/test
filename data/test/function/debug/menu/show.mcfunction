#> test:debug/menu/show
# storage test: debug_work.dlg (title と actions。任意で body / inputs / columns / after_action / exit_action / back) をデバッグメニューの Dialog にして開く
# back {label, cmd} は閉じるボタン(exit_action も back も無ければ目次へ戻る)。控えたコマンド(storage test: debug_work.cmds)はその人の分として oh_my_dat に移す
# @context メニューを開いたプレイヤー
# @within function test:debug/**

data modify storage test: debug_work.dlg merge value {type:"minecraft:multi_action",pause:false}
execute unless data storage test: debug_work.dlg.columns run data modify storage test: debug_work.dlg.columns set value 2
execute unless data storage test: debug_work.dlg.exit_action run function test:debug/menu/exit
data remove storage test: debug_work.dlg.back

function #oh_my_dat:please
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.debug_ui set from storage test: debug_work.cmds
data modify storage test: debug_work.cmds set value []
scoreboard players enable @s test.ui.dialog.debug
tag @s add debug_user
return run function test:debug/menu/show_now with storage test: debug_work
