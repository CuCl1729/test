#> test:enchant/compute_loop
# ench_work.cq の先頭の {id, lv} を1件ずつ合計に足す
# @within
#   function test:enchant/compute
#   function test:enchant/compute_loop
execute unless data storage test: ench_work.cq[0] run return 0
data modify storage test: ench_work.cone set from storage test: ench_work.cq[0]
data remove storage test: ench_work.cq[0]
function test:enchant/compute_one with storage test: ench_work.cone
function test:enchant/compute_loop
