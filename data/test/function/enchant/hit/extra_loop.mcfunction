#> test:enchant/hit/extra_loop
# ench_hit.q の追加ダメージを1件ずつ当てる(倒れたらそこで止める)
# @context 相手
# @within
#   function test:enchant/hit/alive
#   function test:enchant/hit/extra_loop
execute unless data storage test: ench_hit.q[0] run return 0
execute unless score @s test.status.alive matches 1 run return 0
function test:enchant/hit/extra_one with storage test: ench_hit.q[0]
data remove storage test: ench_hit.q[0]
function test:enchant/hit/extra_loop
