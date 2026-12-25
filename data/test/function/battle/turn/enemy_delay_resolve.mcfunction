#> test:battle/turn/enemy_delay_resolve
# 間が空けた後、実際に手番の敵へ行動させる
# @context 戦闘マーカー
# @within function test:battle/turn/enemy_delay_tick

scoreboard players operation #battle_turn test.battle.id = @s test.battle.id
scoreboard players operation #battle_turn test.battle.current_turn = @s test.battle.current_turn

execute at @s as @e[tag=battle_member,tag=enemy,distance=..64] if score @s test.battle.id = #battle_turn test.battle.id if score @s test.battle.turn_order = #battle_turn test.battle.current_turn run function test:battle/enemy_ai/decide
