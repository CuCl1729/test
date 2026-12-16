#> test:action_ai/move/target_cone
# 敵の向きから左右 half 度、射程 range の内の全員。向きは1人ずつ相手を向いて読み、最後に元へ戻す
# @context 敵(実行位置は敵)
# @input
#   macro {range, half}
# @within function test:action_ai/move/strike

execute store result score #cone_yaw0 test.temporary run data get entity @s Rotation[0] 100
$scoreboard players set #cone_half test.temporary $(half)
scoreboard players operation #cone_half test.temporary *= #100 test.constant
tag @s add action_ai_self
$execute as @a[distance=..$(range),gamemode=!spectator,tag=!downed,scores={test.status.alive=1}] run function test:action_ai/move/cone_one
tag @s remove action_ai_self
execute store result entity @s Rotation[0] float 0.01 run scoreboard players get #cone_yaw0 test.temporary
