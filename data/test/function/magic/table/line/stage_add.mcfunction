#> test:magic/table/line/stage_add
# 今の段に要素(magic_table.lab)を足す。もうあれば数を1増やす(幅はアイコン + ×と数字が6ずつ)。
# 段の幅 w と行の数 #mt_rows を、ここまでの一番大きいものにする。段の印・形態(magic_table.cur)と届け方の数 #mt_del も数える
#   (形態は magic_type と同じ決め方: 届け方は後のものが勝ち、範囲は届け方が無いときだけ)
# @context プレイヤー
# @input
#   macro {id}
#       形・修飾・効果の要素
# @within function test:magic/table/line/loop

$data modify storage test: magic_table.cur.flags.$(id) set value 1b
execute if data storage test: magic_table.lab.conflict run function test:magic/table/line/stage_conflict with storage test: magic_table.lab
$execute if data storage test: magic_table.lab{role:"delivery"} run data modify storage test: magic_table.cur.form set value "$(id)"
execute if data storage test: magic_table.lab{role:"delivery"} run scoreboard players add #mt_del test.temporary 1
$execute if data storage test: magic_table.lab{id:"aoe"} unless data storage test: magic_table.cur.form run data modify storage test: magic_table.cur.form set value "$(id)"
$execute store result score #mt_x test.temporary run data get storage test: asset.magic.plate.$(id).adv
$execute if data storage test: magic_table.st[-1].cells[{id:"$(id)"}] run return run function test:magic/table/line/stage_more with storage test: magic_table.lab_q
$data modify storage test: magic_table.st[-1].cells append value {id:"$(id)",n:1,c:{text:"",color:"gray",hover_event:{action:"show_text",value:{text:"",color:"gray"}}}}
data modify storage test: magic_table.st[-1].cells[-1].c.text set from storage test: magic_table.lab.icon
data modify storage test: magic_table.st[-1].cells[-1].c.color set from storage test: magic_table.lab.color
data modify storage test: magic_table.st[-1].cells[-1].c.hover_event.value.text set from storage test: magic_table.lab.label
data modify storage test: magic_table.st[-1].cells[-1].c.hover_event.value.color set from storage test: magic_table.lab.color
execute store result storage test: magic_table.st[-1].cells[-1].w int 1 run scoreboard players get #mt_x test.temporary
execute store result score #mt_y test.temporary run data get storage test: magic_table.st[-1].w
execute if score #mt_x test.temporary > #mt_y test.temporary store result storage test: magic_table.st[-1].w int 1 run scoreboard players get #mt_x test.temporary
execute store result score #mt_x test.temporary run data get storage test: magic_table.st[-1].cells
execute if score #mt_x test.temporary > #mt_rows test.temporary run scoreboard players operation #mt_rows test.temporary = #mt_x test.temporary
