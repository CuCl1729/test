#> test:action_ai/move/windup
# 技の予兆の1tick。終わった瞬間に当て(test:action_ai/move/strike)、攻撃の間隔を置く
# @context 敵(実行位置は敵)
# @within function test:action_ai/tick

# 選んだ技が無い(予兆の途中で読み直したなど)なら予兆をやめる
execute unless data entity @s data.ai_action.cur run return run scoreboard players set @s test.ai.windup 0
scoreboard players remove @s test.ai.windup 1
function test:action_ai/move/telegraph with entity @s data.ai_action.cur
execute if score @s test.ai.windup matches 1.. run return 0
execute store result score @s test.ai.cd run data get entity @s data.ai_action.interval
function test:action_ai/move/strike with entity @s data.ai_action.cur
data remove entity @s data.ai_action.cur
