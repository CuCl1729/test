#> test:action_ai/move/cone_one
# 敵(tag=action_ai_self)から見てこの人が扇の内なら action_ai_target を付ける
# @context 扇の候補の人
# @within function test:action_ai/move/target_cone

tag @s add action_ai_probe
execute as @e[tag=action_ai_self,limit=1] at @s run teleport @s ~ ~ ~ facing entity @a[tag=action_ai_probe,limit=1] feet
tag @s remove action_ai_probe
execute store result score #cone_dy test.temporary run data get entity @e[tag=action_ai_self,limit=1] Rotation[0] 100
# 元の向きとの差を -180..180 に畳み、絶対値にする
scoreboard players operation #cone_dy test.temporary -= #cone_yaw0 test.temporary
scoreboard players add #cone_dy test.temporary 18000
scoreboard players operation #cone_dy test.temporary %= #36000 test.constant
scoreboard players remove #cone_dy test.temporary 18000
execute if score #cone_dy test.temporary matches ..-1 run scoreboard players operation #cone_dy test.temporary *= #-1 test.constant
execute if score #cone_dy test.temporary <= #cone_half test.temporary run tag @s add action_ai_target
