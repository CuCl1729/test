#> test:magic/table/line/stage_link
# 今の段の後ろにつなぎのアイコン(magic_table.lab)を付け、次の段を始める。link_w は2行目から下で空ける幅(前後の空き3ずつを含む)
# @context プレイヤー
# @input
#   macro {id}
#       つなぎの要素
# @within function test:magic/table/line/loop

data modify storage test: magic_table.st[-1].link set value {text:"",color:"gray",hover_event:{action:"show_text",value:{text:"",color:"gray"}}}
data modify storage test: magic_table.st[-1].link.text set from storage test: magic_table.lab.icon
data modify storage test: magic_table.st[-1].link.color set from storage test: magic_table.lab.color
data modify storage test: magic_table.st[-1].link.hover_event.value.text set from storage test: magic_table.lab.label
data modify storage test: magic_table.st[-1].link.hover_event.value.color set from storage test: magic_table.lab.color
$execute store result score #mt_x test.temporary run data get storage test: asset.magic.plate.$(id).adv
execute store result storage test: magic_table.st[-1].link_w int 1 run scoreboard players add #mt_x test.temporary 6
data modify storage test: magic_table.st append value {cells:[],w:0}
data modify storage test: magic_table.cur set value {flags:{}}
scoreboard players set #mt_del test.temporary 0
