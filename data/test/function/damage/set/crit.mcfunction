#> test:damage/set/crit
# @s の会心率と会心ダメージを #damage に入れる(会心ダメージはステータスの値 ÷ 100)
# @context 攻撃する人
# @within
#   function test:attack/prepare_damage
#   function test:battle/action/attack/damage_enemy
#   function test:battle/action/skill_cast/prepare_damage
#   function test:damage/set/physics
scoreboard players operation #damage test.status.crit_rate = @s test.status.crit_rate
scoreboard players operation #damage test.status.crit_damage = @s test.status.crit_damage
scoreboard players operation #damage test.status.crit_damage /= #100 test.constant
