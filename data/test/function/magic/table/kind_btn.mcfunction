#> test:magic/table/kind_btn
# 種類1つの絞り込みボタン(枠のアイコンと名前。選んでいる種類は黄色。ポインタで種類の説明)
# @context プレイヤー
# @input
#   macro {id, label, icon}
#       種類の定義(asset.magic.kinds の1件)
# @within function test:magic/table/kind_loop

$function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/filter {k:\"$(id)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(icon) $(label)",color:"white"}
$execute if data storage test: magic_table{filter:"$(id)"} run data modify storage test: ui_work.dlg.actions[-1].label.color set value "yellow"
data modify storage test: ui_work.dlg.actions[-1].tooltip set from storage test: magic_table.k.desc
