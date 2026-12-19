#> test:shield/aura_take
# 掛ける人 @s の値を、大きい方だけ残す
# @context 加護を持つ人
# @within function test:shield/aura
scoreboard players operation #au_cd test.temporary > @s test.aura.give.crit_damage
scoreboard players operation #au_ed test.temporary > @s test.aura.give.effect_damage
