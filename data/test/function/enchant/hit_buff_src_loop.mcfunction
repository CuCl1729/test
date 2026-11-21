#> test:enchant/hit_buff_src_loop
# @within
#   function test:enchant/hit_buff_src
#   function test:enchant/hit_buff_src_loop
execute unless data storage test: ench_hit.bq[0] run return 0
data modify storage test: ench_hit.b set from storage test: ench_hit.bq[0]
data modify storage test: ench_hit.b.key set from storage test: buff_from.ench_src
function test:enchant/hit_buff_src_one with storage test: ench_hit.b
data remove storage test: ench_hit.bq[0]
function test:enchant/hit_buff_src_loop
