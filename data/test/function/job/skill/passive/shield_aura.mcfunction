#> test:job/skill/passive/shield_aura
# 守護の加護: 近く(ターン制では同じ戦闘)の、シールドを持つ味方の会心ダメージと神秘を上げる人にする。
# 上がる量はシールドが最大HPと同じときの値(表示の単位の整数)で、シールド ÷ 最大HP に比例する(test:shield/aura)
# @context 取った人
# @input
#   macro {crit_damage, effect_damage}
# @within
#   function test:job/recalc_bonus/trait
#   function test:job/recalc_bonus/trait_effect
$scoreboard players set @s test.aura.give.crit_damage $(crit_damage)
$scoreboard players set @s test.aura.give.effect_damage $(effect_damage)
scoreboard players operation @s test.aura.give.crit_damage *= #100 test.constant
scoreboard players operation @s test.aura.give.effect_damage *= #100 test.constant
tag @s add job_aura
