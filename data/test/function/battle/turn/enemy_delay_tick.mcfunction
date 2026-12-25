#> test:battle/turn/enemy_delay_tick
# 敵の行動までの間を1tickずつ減らし、0になったら実際に行動させる
# @context 戦闘マーカー
# @within function test:battle/tick

scoreboard players remove @s test.battle.enemy_delay 1

execute if score @s test.battle.enemy_delay matches 0 run function test:battle/turn/enemy_delay_resolve
