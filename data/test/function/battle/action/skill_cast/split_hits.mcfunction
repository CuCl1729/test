#> test:battle/action/skill_cast/split_hits
# 分裂弾(大魔導士)のターン制版。投射の当たりのあと、同じ戦闘の生きている敵からランダムに
# (multi_shot + 1)回、同じダメージで追加で当てる(同じ敵に何度当たってもよい)
# @context 詠唱者(#target_battle と test: magic_buff は test:battle/action/skill_cast/apply_projectile が用意済み)
# @within function test:battle/action/skill_cast/apply_projectile
scoreboard players set #split_n test.temporary 1
execute if score @s test.multi_shot matches 1.. run scoreboard players operation #split_n test.temporary = @s test.multi_shot
scoreboard players add #split_n test.temporary 1
tag @s add battle_caster
function test:battle/action/skill_cast/split_hit_loop
tag @e remove split_cand
tag @s remove battle_caster
