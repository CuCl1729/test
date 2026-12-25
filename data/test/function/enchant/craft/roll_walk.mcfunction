#> test:enchant/craft/roll_walk
# ench_work.pool を先頭から見て、upto が #en_r 以上の最初の行を ench_work.pick にする
# @within
#   function test:enchant/craft/roll_one
#   function test:enchant/craft/roll_walk
execute unless data storage test: ench_work.pool[0] run return 0
execute store result score #en_u test.temporary run data get storage test: ench_work.pool[0].upto
execute if score #en_r test.temporary <= #en_u test.temporary run return run data modify storage test: ench_work.pick.id set from storage test: ench_work.pool[0].id
data remove storage test: ench_work.pool[0]
function test:enchant/craft/roll_walk
