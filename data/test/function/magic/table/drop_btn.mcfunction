#> test:magic/table/drop_btn
# 外すボタン1つ(「× <アイコン> <要素>」、要素の色)
# @context プレイヤー
# @input
#   macro {i, label, color, icon}
#       並べた位置と要素の名前・色・アイコン
# @within function test:magic/table/drop_loop

$function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/drop {i:$(i)}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"× $(icon) $(label)",color:"$(color)"}
