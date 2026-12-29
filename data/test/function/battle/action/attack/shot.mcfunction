#> test:battle/action/attack/shot
# 特殊合成の「通常攻撃と一緒に弾も出る」のターン制の分。狙った相手がまだ生きていれば、倍率を掛けてもう1回当てる
# (範囲+ で余分に当たった相手には出さない)
# @context 手番の人(battle_attacker)
# @input
#   macro {multiplier}
# @within function test:battle/action/attack/resolve

$scoreboard players set #big_p test.temporary $(multiplier)
function test:damage/set/scale {who:"#damage"}
execute as @e[tag=battle_target,tag=!ench_extra,scores={test.status.alive=1}] if score @s test.battle.id = #target_battle test.battle.id at @s run particle end_rod ~ ~1 ~ 0.3 0.3 0.3 0.05 10
execute as @e[tag=battle_target,tag=!ench_extra,scores={test.status.alive=1}] if score @s test.battle.id = #target_battle test.battle.id run function test:battle/action/attack/hit
