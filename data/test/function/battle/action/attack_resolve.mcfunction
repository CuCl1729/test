#> test:battle/action/attack_resolve
# @e[tag=battle_target] = 決定済みの対象(1体)。同じ戦闘エリア内の対象へダメージを与える
# プレイヤーはリアルタイムと同じく武器の damage(倍率・基礎値・属性)で計算する(test:battle/action/attack_damage_player)。
# 敵は武器を持たないので、攻撃力をそのまま物理ダメージにする
# @context 攻撃者
# @within
#   function test:battle/action/attack
#   function test:battle/ui/target_confirm
#   function test:battle/ui/target_minecart_resolve

execute if entity @s[type=player] run function test:battle/action/attack_damage_player
# 手番の武器のエンチャント(命中時の効果は test:enchant/battle_hit_fx が読む)
data remove storage test: battle_ench
execute if entity @s[type=player] if data storage test: attack.player.test.ench run data modify storage test: battle_ench set from storage test: attack.player.test.ench
execute unless entity @s[type=player] run function test:battle/action/attack_damage_enemy

# 対象が複数(範囲攻撃)いる場合でもそれぞれ個別にダメージ計算・メッセージ表示するため、
# 攻撃者を一時タグで参照できるようにしてから対象ごとにループする
tag @s add battle_attacker

# 対象は同じ戦闘のものだけ(他のアリーナで選択中の敵を巻き込まない)
scoreboard players operation #target_battle test.battle.id = @s test.battle.id
# 範囲+: 狙った相手に近い敵にも当てる(倍率は test:enchant/battle_target_hit)
execute if data storage test: battle_ench.targets unless data storage test: battle_ench{targets:0} run function test:enchant/battle_targets with storage test: battle_ench
execute as @e[tag=battle_target] if score @s test.battle.id = #target_battle test.battle.id run function test:enchant/battle_target_hit {fn:"battle/action/attack_hit"}
tag @e remove ench_extra
data remove storage test: battle_ench

tag @e remove battle_attacker
function test:battle/target/clear

function test:battle/turn_end
