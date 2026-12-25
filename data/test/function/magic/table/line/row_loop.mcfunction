#> test:magic/table/line/row_loop
# 並べた要素の #mt_r 行目を magic_table.line に足す(段ごとに先頭の要素を1つずつ取り出す)。#mt_rows 行まで続ける
# @within
#   function test:magic/table/line/list
#   function test:magic/table/line/row_loop

execute if score #mt_r test.temporary >= #mt_rows test.temporary run return 0
execute if score #mt_r test.temporary matches 1.. run data modify storage test: magic_table.line.extra append value {text:"\n"}
data modify storage test: magic_table.rq set from storage test: magic_table.st
data modify storage test: magic_table.st set value []
function test:magic/table/line/row_stage
scoreboard players add #mt_r test.temporary 1
function test:magic/table/line/row_loop
