#> test:action_ai/start
# 予兆を始める(止まって、windup tick のあいだ予兆を出す。test:action_ai/windup)
# @context 敵(実行位置は敵)
# @input
#   macro {windup}
# @within function test:action_ai/decide
$scoreboard players set @s test.ai.windup $(windup)
playsound minecraft:entity.evoker.prepare_attack hostile @a[distance=..24] ~ ~ ~ 0.7 1.4
