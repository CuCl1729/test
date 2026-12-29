#> test:magic/table/elements/btn
# 要素1つのボタン(種類の形の枠にアイコンを重ねた押せる文字。押すと末尾に足す)を magic_table.els_line に足す。
# ポインタで名前(要素の色)・説明・種類。入らなければ、または種類の頭なら、前に行の区切りを入れる
# @context プレイヤー
# @input
#   macro {id, label, color, form}
#       要素(asset.magic.types / effects の1つ)。form は最後の段の形態(test:magic/table/line/list)
# @within function test:magic/table/elements/loop

$execute store result score #mt_pw test.temporary run data get storage test: asset.magic.plate.$(id).w
scoreboard players operation #mt_x test.temporary = #mt_rw test.temporary
scoreboard players operation #mt_x test.temporary += #mt_pw test.temporary
execute if score #mt_x test.temporary matches 193.. run scoreboard players set #mt_new test.temporary 1
execute if score #mt_new test.temporary matches 1 if score #mt_any test.temporary matches 1 run data modify storage test: magic_table.els_line.extra append from storage test: asset.magic.plate_break
execute if score #mt_new test.temporary matches 1 run scoreboard players set #mt_rw test.temporary 0
scoreboard players operation #mt_rw test.temporary += #mt_pw test.temporary
scoreboard players set #mt_new test.temporary 0
scoreboard players set #mt_any test.temporary 1

$function test:ui/dialog/cmd {cmd:"function test:magic/table/add {id:\"$(id)\"}"}
$data modify storage test: magic_table.c set value {text:"",extra:[{text:"",color:"gray"},{text:"",color:"$(color)"}],hover_event:{action:"show_text",value:{text:"",extra:[{text:"$(label)",color:"$(color)"}]}}}
# 今足しても付かないもの(前の段に合わないつなぎ、同じ段の2つ目の届け方、同じ段の競合する要素)は暗くする。押せるのは同じ
$execute if data storage test: magic_table.el{kind:"link"} unless data storage test: magic_table.el{after:["$(form)"]} run data modify storage test: magic_table.c.extra[] merge value {color:"dark_gray"}
execute if data storage test: magic_table.el{role:"delivery"} if score #mt_del test.temporary matches 1.. run data modify storage test: magic_table.c.extra[] merge value {color:"dark_gray"}
execute if data storage test: magic_table.el.conflict run function test:magic/table/elements/conflict with storage test: magic_table.el
$data modify storage test: magic_table.c.extra[0].text set from storage test: asset.magic.plate.$(id).frame
$data modify storage test: magic_table.c.extra[1].text set from storage test: asset.magic.plate.$(id).icon
data modify storage test: magic_table.c.click_event set from storage test: ui_work.click
execute if data storage test: magic_table.el.desc run data modify storage test: magic_table.c.hover_event.value.extra append value "\n"
execute if data storage test: magic_table.el.desc run data modify storage test: magic_table.c.hover_event.value.extra append value {text:"",color:"white"}
execute if data storage test: magic_table.el.desc run data modify storage test: magic_table.c.hover_event.value.extra[-1].text set from storage test: magic_table.el.desc
data modify storage test: magic_table.c.hover_event.value.extra append value "\n"
data modify storage test: magic_table.c.hover_event.value.extra append value {text:"",color:"gray"}
data modify storage test: magic_table.c.hover_event.value.extra[-1].text set from storage test: magic_table.k.label
# 作るときに使う相
data modify storage test: magic_table.c.hover_event.value.extra append value {text:"\n相 ",color:"gray",extra:[{text:"",color:"white"}]}
$data modify storage test: magic_table.c.hover_event.value.extra[-1].extra[0].text set from storage test: asset.magic.aspect.$(id).text
data modify storage test: magic_table.els_line.extra append from storage test: magic_table.c
