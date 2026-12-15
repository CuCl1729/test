#> test:job/ui/list_open
# 解放済みの職業のボタン「<名前> Lv.N」。ポインタを重ねると説明とスキルポイントが出る
# @context プレイヤー(please実行済み)
# @input
#   macro {id, label, color, lv, sp}
#       職業の定義と、その人のレベル・スキルポイント
# @within function test:job/ui/list_item

$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/tree {job:\"$(id)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(label) Lv.$(lv)",color:"$(color)"}
data modify storage test: ui_work.lines set value []
function test:job/ui/desc with storage test: job_work.ui_e
$data modify storage test: ui_work.lines append value {text:"スキルポイント $(sp)"}
function test:ui/dialog/lines
data modify storage test: ui_work.dlg.actions[-1].tooltip set from storage test: ui_work.joined
