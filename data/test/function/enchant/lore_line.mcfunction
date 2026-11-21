#> test:enchant/lore_line
# シートから消えた id は書かない。レベルは X(10)までローマ数字、それより上は数字
# @input
#   macro {id, lv}
#       1行足す
# @within function test:enchant/lore_loop
$execute unless data storage test: asset.enchant.$(id) run return 0
data modify storage test: ench_work.line set value [{italic:0b,color:"light_purple",text:""},{italic:0b,color:"light_purple",text:" "}]
$data modify storage test: ench_work.line[0].text set from storage test: asset.enchant.$(id).name
$data modify storage test: ench_work.line[1].text set value " $(lv)"
$execute if data storage test: ench_work.roman[$(lv)] run data modify storage test: ench_work.line[1].text set value " "
$execute if data storage test: ench_work.roman[$(lv)] run data modify storage test: ench_work.line append value {italic:0b,color:"light_purple",text:""}
$execute if data storage test: ench_work.roman[$(lv)] run data modify storage test: ench_work.line[2].text set from storage test: ench_work.roman[$(lv)]
data modify storage test: loot.item.components."minecraft:lore" append from storage test: ench_work.line
