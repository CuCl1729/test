#> test:enchant/battle_targets
# ターン制の戦闘で1体を狙う攻撃の範囲+。
# 狙った相手(battle_target)に近い順に、同じ戦闘(#target_battle)の生きている敵へ battle_target と ench_extra を付ける。
# 乱数は使わない。敵が足りなければ居るぶんだけ
# @input
#   macro {targets, rate}
#       余分に当てる数 / rate: その相手へのダメージの倍率(%)
# @within
#   function test:battle/action/attack_resolve
#   function test:battle/action/skill_cast/apply_projectile
$scoreboard players set #ent_n test.temporary $(targets)
$scoreboard players set #ent_rate test.temporary $(rate)
function test:enchant/battle_targets_loop
