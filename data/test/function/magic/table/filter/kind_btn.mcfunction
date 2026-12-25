#> test:magic/table/filter/kind_btn
# 絞り込みの行(storage test: magic_table.fl)に種類1つの [枠のアイコン] を足す(選んでいる種類は黄色。ポインタで種類の名前と説明)
# @context プレイヤー
# @input
#   macro {id, label, icon, desc}
#       種類(asset.magic.kinds の1つ)
# @within function test:magic/table/filter/kind_loop

$function test:ui/dialog/cmd {cmd:"function test:magic/table/filter/do {k:\"$(id)\"}"}
$data modify storage test: magic_table.fl.extra append value {text:" [$(icon)]",color:"white",hover_event:{action:"show_text",value:[{text:"$(label)",color:"white"},"\n",{text:"$(desc)",color:"gray"}]}}
$execute if data storage test: magic_table{filter:"$(id)"} run data modify storage test: magic_table.fl.extra[-1].color set value "yellow"
data modify storage test: magic_table.fl.extra[-1].click_event set from storage test: ui_work.click
