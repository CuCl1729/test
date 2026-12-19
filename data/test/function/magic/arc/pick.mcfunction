#> test:magic/arc/pick
# radius 以内で、戦闘中でなく、まだ当たっていない一番近い敵に arc_next を付ける
# @context 投射体(その位置で)
# @input
#   macro {radius}
# @within function test:magic/arc/jump
$execute as @e[tag=enemy,tag=!battle_member,tag=!homing_skip,scores={test.status.alive=1},distance=..$(radius),sort=nearest,limit=1] run tag @s add arc_next
