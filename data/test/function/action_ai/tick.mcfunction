#> test:action_ai/tick
# test:action の敵の1tick。予兆の途中なら続き、そうでなければ次の動きを決める(test:action_ai/decide)。
# 数値はシートの敵のタブ(data.ai_action)
# @context 敵(実行位置は敵)
# @within function test:tick
scoreboard players remove @s[scores={test.ai.cd=1..}] test.ai.cd 1
execute if score @s test.ai.windup matches 1.. if data entity @s data.ai_action.moves[0] run return run function test:action_ai/move/windup
execute if score @s test.ai.windup matches 1.. run return run function test:action_ai/windup with entity @s data.ai_action
function test:action_ai/decide with entity @s data.ai_action
