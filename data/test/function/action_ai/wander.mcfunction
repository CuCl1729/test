#> test:action_ai/wander
# 誰もいないあいだは、ときどき向きを変えながらゆっくり歩く(向きを変えるのはフィールドAIと同じ test:battle/field_ai/wander_turn)
# @context 敵(実行位置は敵)
# @input
#   macro {dist}
# @within function test:action_ai/decide
scoreboard players set #wander_timer test.buff.work 0
execute store result score #wander_timer test.buff.work run data get entity @s data.ai_field.wander_timer
execute if score #wander_timer test.buff.work matches ..0 run function test:battle/field_ai/wander_turn
execute if score #wander_timer test.buff.work matches 1.. store result entity @s data.ai_field.wander_timer int 1 run scoreboard players remove #wander_timer test.buff.work 1
$execute at @s run function test:action_ai/step {dist:$(dist)}
