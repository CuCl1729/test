#> test:damage/atk_pct
# @s の攻撃力 × #big_p %(切り捨て)を、#damage test.<el>_damage(大きな数)に入れる
# @input
#   macro {el}
#       属性
# @within
#   function test:battle/action/attack_damage_enemy_element
#   function test:battle/action/job_skill/handler/damage_cone
#   function test:battle/enemy_ai/part/strike_damage
#   function test:job/skill/handler/damage_cone

execute store result score #a test.big.hi run scoreboard players get @s test.status.atk.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.atk.lo
function test:big/mul_pct
$scoreboard players operation #damage test.$(el)_damage.hi = #a test.big.hi
$scoreboard players operation #damage test.$(el)_damage.lo = #a test.big.lo
