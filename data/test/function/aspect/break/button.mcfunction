#> test:aspect/break/button
# 分解するボタンを、名前を付けてスロット26に置く
# @context 分解台のマーカー(実行位置は樽)
# @within function test:aspect/break/craft

data remove block ~ ~ ~ Items[{Slot:26b}]
data modify block ~ ~ ~ Items append value {Slot:26b,id:"minecraft:lime_stained_glass_pane",count:1,components:{"minecraft:custom_name":{text:"分解",color:"green",italic:false},"minecraft:custom_data":{test:{button:1b}}}}
