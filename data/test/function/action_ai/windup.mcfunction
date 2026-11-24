#> test:action_ai/windup
# 予兆の1tick。範囲 0 は敵の前に小さな印、1以上は足元に半径 radius の円。終わった瞬間に当てる(test:action_ai/strike)
# @context 敵(実行位置は敵)
# @input
#   macro {radius, interval}
# @within function test:action_ai/tick
scoreboard players remove @s test.ai.windup 1
$scoreboard players set #ai_r test.temporary $(radius)
execute if score #ai_r test.temporary matches 0 run particle minecraft:crit ^ ^1.2 ^0.8 0.15 0.15 0.15 0 2
$execute if score #ai_r test.temporary matches 1.. run function test:action_ai/ring {r:$(radius)}
execute if score @s test.ai.windup matches 1.. run return 0
$scoreboard players set @s test.ai.cd $(interval)
function test:action_ai/strike with entity @s data.ai_action
