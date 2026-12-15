#> test:magic/table/tick
# 樽に右クリックと左クリックを受ける interaction(tag=magic_table_i)が重なっていなければ置く。
# 右クリックで Dialog を開き(test:gather/interact → test:magic/table/open)、工場では左クリックで壊れる(test:farm/attacked → test:magic/table/hit)
# @context 魔法台のマーカー(test:station/tick から毎tick。実行位置は樽)
# @within function test:station/**

execute align xyz positioned ~0.5 ~ ~0.5 unless entity @e[type=interaction,tag=magic_table_i,distance=..0.1] run summon interaction ~ ~ ~ {width:1.02f,height:1.02f,response:1b,Tags:["magic_table_i"]}
