#> test:research/ui/list_item
# 研究1つのボタンを一覧に足す(文字と色は test:research/eval が作る名前、説明は条件の行)
# @context プレイヤー(oh_my_dat は @s を指している)
# @input
#   macro {id}
#       研究のid
# @within function test:research/ui/list_loop

$function test:research/eval {id:"$(id)"}
$function test:ui/dialog/btn {label:"",cmd:"function test:research/ui/detail {id:\"$(id)\"}"}
data modify storage test: ui_work.dlg.actions[-1].label set from storage test: research_work.item.components."minecraft:custom_name"
data modify storage test: ui_work.lines set from storage test: research_work.lore
function test:ui/dialog/lines
execute if data storage test: ui_work.joined.extra[0] run data modify storage test: ui_work.dlg.actions[-1].tooltip set from storage test: ui_work.joined
