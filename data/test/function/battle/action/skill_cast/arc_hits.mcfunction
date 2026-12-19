#> test:battle/action/skill_cast/arc_hits
# 連鎖のターン制版。投射の当たりのあと、同じ戦闘のまだ当たっていない生きている敵へ、直前に当たった敵から
# 一番近い順に count 回跳ねる。跳ねるたびにダメージを rate %にする(重なる)
# @context 詠唱者(#target_battle・#damage・test: magic_buff は test:battle/action/skill_cast/apply_projectile が用意済み)
# @within function test:battle/action/skill_cast/apply_projectile
execute store result score #arc_n test.temporary run data get storage test: magic.player.arc.count
execute store result score #arc_p test.temporary run data get storage test: magic.player.arc.rate
execute as @e[tag=battle_target] if score @s test.battle.id = #target_battle test.battle.id run tag @s add arc_done
tag @e[tag=arc_done,limit=1] add arc_from
tag @s add battle_caster
function test:battle/action/skill_cast/arc_hit_loop
tag @e remove arc_done
tag @e remove arc_from
tag @e remove arc_next
tag @e remove arc_cand
tag @s remove battle_caster
