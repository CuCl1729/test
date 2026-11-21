#> test:battle/target/exists
# @sと同じ戦闘(test.battle.id)で battle_target が付いたものがいれば1、いなければ0を返す。
# アリーナは最大4つ同時に動くので、battle_target は必ず戦闘IDで絞って参照する
# @context その戦闘の参加者(行動している人、選ばれた敵、戦闘マーカーのどれでもよい)
# @within
#   function test:battle/action/skill_cast/apply_projectile
#   function test:battle/ui/target_resolve
#   function test:equip/proc/cast_battle_projectile

scoreboard players operation #target_battle test.battle.id = @s test.battle.id
execute as @e[tag=battle_target] if score @s test.battle.id = #target_battle test.battle.id run return 1
return 0
