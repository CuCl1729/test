#> test:magic/table/el_btn
# 要素1つのボタン(要素の色。押すと末尾に足す)
# @context プレイヤー
# @input
#   macro {id, label, color}
#       要素の定義
# @within function test:magic/table/el_loop

$function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/add {id:\"$(id)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(label)",color:"$(color)"}
