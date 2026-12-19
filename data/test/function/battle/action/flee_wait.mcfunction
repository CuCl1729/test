#> test:battle/action/flee_wait
# 逃げた人を見守る。離す処理を待つ間(flee_pending)は test:battle/action/flee_move を呼び、その後は猶予が切れたら印 flee_safe を外す。
# 印のある間はフィールドの敵に襲われない(test:battle/field_ai/chase_step)。また戦闘に入ったら印を外す
# @context 印 flee_safe の付いたプレイヤー(その場で)
# @within function test:tick

tag @s[tag=battle_member] remove flee_pending
execute if entity @s[tag=battle_member] run return run tag @s remove flee_safe
scoreboard players add @s test.battle.flee_wait 1
execute if entity @s[tag=flee_pending] run return run function test:battle/action/flee_move
execute if score @s test.battle.flee_wait matches 0.. run tag @s remove flee_safe
