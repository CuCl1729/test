#> test:action/material/consume_loop
# 実行位置 = 鍛冶場マーカー。material_work.queue を先頭から1件ずつ消費し、空になったら止まる
# @within
#   function test:action/material/consume
#   function test:action/material/consume_loop

execute unless data storage test: material_work.queue[0] run return 0

data modify storage test: material_work.entry set from storage test: material_work.queue[0]
data remove storage test: material_work.queue[0]
function test:action/material/consume_one with storage test: material_work.entry

function test:action/material/consume_loop
