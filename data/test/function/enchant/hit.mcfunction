#> test:enchant/hit
# 攻撃の場面(storage test: buff_from)の ench(命中時のバフ・追加ダメージ・撃破時の回復と、武器の改造の効果 ench.fx)を当てる。
# 場面を開く側(test:attack/damage・test:projectile/move/body・test:magic/aoe/cast_body・ビーム・場のパルス)が、
# 武器の test.ench か魔法の段の data.ench を buff_from.ench に置く。ダメージと表示のあとに呼ぶこと
# @context 当たった相手
# @within
#   function test:attack/hit_apply
#   function test:battle/action/skill_cast/magic_hit
#   function test:enchant/battle/hit_fx
#   function test:magic/hit
execute if score @s test.status.alive matches 1 run function test:enchant/hit/alive
# 武器の改造の「命中時」「会心時」。#crit_hit は直前の test:damage/ の結果
execute if data storage test: buff_from.ench.fx store result score #fx_caster test.temporary run data get storage test: buff_from.caster
execute if data storage test: buff_from.ench.fx.hit[0] run function test:enchant/fx/run {path:"buff_from.ench.fx.hit"}
execute if data storage test: buff_from.ench.fx.crit[0] if score #crit_hit test.temporary matches 1 run function test:enchant/fx/run {path:"buff_from.ench.fx.crit"}
# 撃破時: このヒットで倒れたら1回だけ(同じ tick に別のヒットが重なっても1回)
execute if score @s test.status.alive matches 0 unless entity @s[tag=ench_healed] run function test:enchant/hit/kill
