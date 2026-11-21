#> test:enchant/extra_loop
# @s = 相手。ench_hit.q の追加ダメージを1件ずつ当てる(倒れたらそこで止める)
execute unless data storage test: ench_hit.q[0] run return 0
execute unless score @s test.status.hp matches 1.. run return 0
function test:enchant/extra_one with storage test: ench_hit.q[0]
data remove storage test: ench_hit.q[0]
function test:enchant/extra_loop
