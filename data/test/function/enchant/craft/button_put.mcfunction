#> test:enchant/craft/button_put
# @input
#   macro {lv, count, name}
#       費用(経験値レベル・素材の個数・素材の名前)
# @within function test:enchant/craft/button
$data modify block ~ ~ ~ Items append value {Slot:26b,id:"minecraft:lime_stained_glass_pane",count:1,components:{"minecraft:custom_name":{italic:0b,color:"green",text:"エンチャント"},"minecraft:lore":[{italic:0b,color:"gray",text:"経験値 Lv$(lv)"},{italic:0b,color:"gray",text:"$(name) x$(count)"}],"minecraft:custom_data":{test:{button:1b}}}}
