#> test:magic/arc/skip_loop
# 当たった一覧(test: arc_work.q)の敵に homing_skip を付ける(跳ね先に選ばない)
# @context 投射体
# @within
#   function test:magic/arc/jump
#   function test:magic/arc/skip_loop
execute unless data storage test: arc_work.q[0] run return 0
execute store result score #arc_e test.temporary run data get storage test: arc_work.q[0]
execute as @e[tag=enemy] if score @s test.magic.eid = #arc_e test.temporary run tag @s add homing_skip
data remove storage test: arc_work.q[0]
function test:magic/arc/skip_loop
