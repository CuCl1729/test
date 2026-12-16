#> test:action_ai/move/target_one
# 射程の内の一番近い1人
# @context 敵(実行位置は敵)
# @input
#   macro {range, half}
# @within function test:action_ai/move/strike

$execute as @a[distance=..$(range),gamemode=!spectator,tag=!downed,scores={test.status.alive=1},sort=nearest,limit=1] run tag @s add action_ai_target
