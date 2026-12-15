#> test:magic/table/el_btn
# 要素1つのボタン(アイコンと名前、要素の色。押すと末尾に足す)。ポインタで説明と種類
# @context プレイヤー
# @input
#   macro {id, label, color, icon}
#       要素の定義(storage test: magic_table.el。説明は .desc、種類は magic_table.k)
# @within function test:magic/table/el_loop

$function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/add {id:\"$(id)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(icon) $(label)",color:"$(color)"}
data modify storage test: ui_work.dlg.actions[-1].tooltip set value {text:"",extra:[]}
execute if data storage test: magic_table.el.desc run data modify storage test: ui_work.dlg.actions[-1].tooltip.extra append value {text:"",color:"white"}
execute if data storage test: magic_table.el.desc run data modify storage test: ui_work.dlg.actions[-1].tooltip.extra[-1].text set from storage test: magic_table.el.desc
execute if data storage test: magic_table.el.desc run data modify storage test: ui_work.dlg.actions[-1].tooltip.extra append value "\n"
data modify storage test: ui_work.dlg.actions[-1].tooltip.extra append value {text:"",color:"gray"}
data modify storage test: ui_work.dlg.actions[-1].tooltip.extra[-1].text set from storage test: magic_table.k.label
