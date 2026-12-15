#> test:magic/table/drop_btn
# 外すボタン1つ(「× <要素>」、要素の色)
# @context プレイヤー
# @input
#   macro {i, label, color}
#       並べた位置と要素の名前・色
# @within function test:magic/table/drop_loop

$function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/drop {i:$(i)}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"× $(label)",color:"$(color)"}
