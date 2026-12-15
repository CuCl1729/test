#> test:magic/table/spill
# 樽のスロット23の物を、樽の上に落とす
# @context 魔法台のマーカー(実行位置は樽)
# @within function test:magic/table/enter

data modify storage test: magic_table.spill set from block ~ ~ ~ Items[{Slot:23b}]
data remove storage test: magic_table.spill.Slot
summon item ~ ~1 ~ {Item:{id:"minecraft:stone",count:1},Tags:["magic_table_spill"]}
data modify entity @n[type=item,tag=magic_table_spill] Item set from storage test: magic_table.spill
tag @e[type=item,tag=magic_table_spill] remove magic_table_spill
data remove block ~ ~ ~ Items[{Slot:23b}]
