#> test:action_ai/hit
# 敵の攻撃を1人に当てる(#damage は test:battle/action/attack_damage_enemy が作ったもの。damage/ は書き換えない)
# @context 当たった人(攻撃した敵は tag=battle_attacker)
# @within function test:action_ai/strike
function test:damage/
function test:battle/action/attack_hit_buff
