#> test:debug/aspect_add
# 相を全部 +10 する
# @context プレイヤー
# @within function test:debug/menu/page/research

data modify storage test: debug_work.kt set from storage test: asset.aspects
function test:debug/aspect_add/loop
tellraw @s {text:"相 全部+10",color:"gray"}
