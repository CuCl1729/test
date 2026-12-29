#> test:battle/action/attack/resolve
# @e[tag=battle_target] = 決定済みの対象(1体)。同じ戦闘エリア内の対象へダメージを与える
# プレイヤーはリアルタイムと同じく武器の damage(倍率・基礎値・属性)で計算する(test:battle/action/attack/damage_player)。
# 敵は武器を持たないので、攻撃力をそのまま物理ダメージにする
# @context 攻撃者
# @within
#   function test:battle/action/attack
#   function test:battle/ui/target/confirm
#   function test:battle/ui/target/minecart_resolve

execute if entity @s[type=player] run function test:battle/action/attack/damage_player
# 手番の武器のエンチャント(命中時の効果は test:enchant/battle/hit_fx が読む)
data remove storage test: battle_ench
data remove storage test: battle_shot
execute if entity @s[type=player] if data storage test: attack.player.test.shot run data modify storage test: battle_shot set from storage test: attack.player.test.shot
execute if entity @s[type=player] if data storage test: attack.player.test.ench run data modify storage test: battle_ench set from storage test: attack.player.test.ench
execute unless entity @s[type=player] run function test:battle/action/attack/damage_enemy

# 対象が複数(範囲攻撃)いる場合でもそれぞれ個別にダメージ計算・メッセージ表示するため、
# 攻撃者を一時タグで参照できるようにしてから対象ごとにループする
tag @s add battle_attacker

# 対象は同じ戦闘のものだけ(他のアリーナで選択中の敵を巻き込まない)
scoreboard players operation #target_battle test.battle.id = @s test.battle.id
# 範囲+: 狙った相手に近い敵にも当てる(倍率は test:enchant/battle/target_hit)
execute if data storage test: battle_ench.targets unless data storage test: battle_ench{targets:0} run function test:enchant/battle/targets with storage test: battle_ench
execute as @e[tag=battle_target] if score @s test.battle.id = #target_battle test.battle.id run function test:enchant/battle/target_hit {fn:"battle/action/attack/hit"}
execute if data storage test: battle_shot run function test:battle/action/attack/shot with storage test: battle_shot
data remove storage test: battle_shot
tag @e remove ench_extra
data remove storage test: battle_ench

tag @e remove battle_attacker
function test:battle/target/clear

function test:battle/turn_end
