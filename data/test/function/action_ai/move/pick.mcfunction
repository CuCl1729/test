#> test:action_ai/move/pick
# 技(data.ai_action.moves、射程の短い順)のうち、一番近い人に届く最初のものを選び、予兆を始める
# @context 敵(実行位置は敵)
# @within function test:action_ai/decide

data modify storage test: action_ai_work.moves set from entity @s data.ai_action.moves
execute unless function test:action_ai/move/pick_loop run return 0
data modify entity @s data.ai_action.cur set from storage test: action_ai_work.moves[0]
execute store result score @s test.ai.windup run data get entity @s data.ai_action.cur.windup
playsound minecraft:entity.evoker.prepare_attack hostile @a[distance=..24] ~ ~ ~ 0.7 1.4
