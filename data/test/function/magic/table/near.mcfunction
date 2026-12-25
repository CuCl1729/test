#> test:magic/table/near
# 魔法台(の interaction)が6ブロック以内にあれば1を返す。無ければそう伝えて失敗する
# @context プレイヤー
# @within
#   function test:magic/table/add
#   function test:magic/table/clear
#   function test:magic/table/craft
#   function test:magic/table/drop/do
#   function test:magic/table/drop/list
#   function test:magic/table/filter/do
#   function test:magic/table/open

execute if entity @e[type=interaction,tag=magic_table_i,distance=..6] run return 1
tellraw @s {text:"魔法台から離れている",color:"gray"}
return fail
