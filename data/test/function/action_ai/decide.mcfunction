#> test:action_ai/decide
# 追う距離の内に起きている人がいなければ歩き回る。いれば一番近い人へ向き、射程の内で攻撃の間隔があいていれば予兆を始める。
# 射程の内ならその場で待ち、外なら進む
# @context 敵(実行位置は敵)
# @input
#   macro {chase, wander, range, speed}
# @within function test:action_ai/tick
$execute unless entity @a[distance=..$(chase),gamemode=!spectator,tag=!downed,scores={test.status.alive=1}] run return run function test:action_ai/wander {dist:$(wander)}
$execute facing entity @a[distance=..$(chase),gamemode=!spectator,tag=!downed,scores={test.status.alive=1},sort=nearest,limit=1] feet run tp @s ~ ~ ~ ~ 0
# 技(シートの「敵のアクション技」)のある敵は、距離で技を選ぶ(test:action_ai/move/pick)
$execute if data entity @s data.ai_action.moves[0] if entity @a[distance=..$(range),gamemode=!spectator,tag=!downed,scores={test.status.alive=1}] unless score @s test.ai.cd matches 1.. run return run function test:action_ai/move/pick
$execute if entity @a[distance=..$(range),gamemode=!spectator,tag=!downed,scores={test.status.alive=1}] unless score @s test.ai.cd matches 1.. run return run function test:action_ai/start with entity @s data.ai_action
$execute if entity @a[distance=..$(range),gamemode=!spectator,tag=!downed,scores={test.status.alive=1}] run return 0
$execute at @s run function test:action_ai/step {dist:$(speed)}
