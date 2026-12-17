#> test:ui/dialog/begin
# プレイヤー用の Dialog を組み立て始める(storage test: ui_work.dlg / cmds を空にし、その人の通し番号 test.ui.dialog.seq を進める)
# 続けて test:ui/dialog/btn でボタンを足し、test:ui/dialog/show で開く
# @context Dialog を開くプレイヤー
# @input
#   macro {title}
#       題名
# @within
#   function test:job/ui/abandon_ask
#   function test:job/ui/list
#   function test:job/ui/reset_ask
#   function test:job/ui/tree_head
#   function test:magic/table/drop_list
#   function test:magic/table/open
#   function test:research/ui/detail
#   function test:research/ui/list

scoreboard players add @s test.ui.dialog.seq 1
execute if score @s test.ui.dialog.seq matches 2000000.. run scoreboard players set @s test.ui.dialog.seq 1
$data modify storage test: ui_work.dlg set value {type:"minecraft:multi_action",title:"$(title)",pause:false,columns:2,actions:[]}
data modify storage test: ui_work.cmds set value []
