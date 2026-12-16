#> test:action_ai/move/reach
# 射程の内に起きている人がいれば 1
# @context 敵(実行位置は敵)
# @input
#   macro {range}
# @within function test:action_ai/move/pick_try

$execute if entity @a[distance=..$(range),gamemode=!spectator,tag=!downed,scores={test.status.alive=1}] run return 1
return fail
