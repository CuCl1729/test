#> test:magic/table/filter/list
# 本文に絞り込みの行を足す: [すべて] と、種類ごとの [枠のアイコン](選んでいるものは黄色。ポインタで種類の名前と説明)
# @context プレイヤー(test:magic/table/open から。magic_table.filter は読み込み済み)
# @within function test:magic/table/open

data modify storage test: magic_table.fl set value {text:"",extra:[]}
function test:ui/dialog/cmd {cmd:"function test:magic/table/filter/do {k:\"\"}"}
data modify storage test: magic_table.fl.extra append value {text:"[すべて]",color:"white",hover_event:{action:"show_text",value:"絞り込みをやめる"}}
execute unless data storage test: magic_table.filter run data modify storage test: magic_table.fl.extra[-1].color set value "yellow"
data modify storage test: magic_table.fl.extra[-1].click_event set from storage test: ui_work.click
data modify storage test: magic_table.kq set from storage test: asset.magic.kinds
function test:magic/table/filter/kind_loop
data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body[-1].contents set from storage test: magic_table.fl
