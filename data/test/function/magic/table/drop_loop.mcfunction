#> test:magic/table/drop_loop
# magic_table.q の先頭から1つずつ、外すボタンにする(magic_table.d.i が位置)
# @context プレイヤー
# @within
#   function test:magic/table/drop_list
#   function test:magic/table/drop_loop

execute unless data storage test: magic_table.q[0] run return 0
data modify storage test: magic_table.lab_q set value {id:""}
data modify storage test: magic_table.lab_q.id set from storage test: magic_table.q[0]
data remove storage test: magic_table.q[0]
function test:magic/table/label with storage test: magic_table.lab_q
data modify storage test: magic_table.d.label set from storage test: magic_table.lab.label
data modify storage test: magic_table.d.color set from storage test: magic_table.lab.color
data modify storage test: magic_table.d.icon set from storage test: magic_table.lab.icon
function test:magic/table/drop_btn with storage test: magic_table.d
execute store result score #mt_i test.temporary run data get storage test: magic_table.d.i
execute store result storage test: magic_table.d.i int 1 run scoreboard players add #mt_i test.temporary 1
function test:magic/table/drop_loop
