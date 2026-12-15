#> test:magic/table/label
# 要素の定義(タイプか効果。label・color・icon・kind)を magic_table.lab に写す。無い要素は「?」の灰色、アイコンの無い要素は ・
# @input
#   macro {id}
#       要素id
# @within
#   function test:magic/table/drop_loop
#   function test:magic/table/line_loop

data modify storage test: magic_table.lab set value {label:"?",color:"gray"}
$execute if data storage test: asset.magic.types[{id:"$(id)"}] run data modify storage test: magic_table.lab set from storage test: asset.magic.types[{id:"$(id)"}]
$execute if data storage test: asset.magic.effects[{id:"$(id)"}] run data modify storage test: magic_table.lab set from storage test: asset.magic.effects[{id:"$(id)"}]
execute unless data storage test: magic_table.lab.icon run data modify storage test: magic_table.lab.icon set value "・"
