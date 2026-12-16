#> test:damage/el_pct
# <who> の test.<el>_damage(大きな数)に #big_p(%)を掛ける(切り捨て。範囲を超えたら止める)。100% なら何もしない
# @input
#   macro {who, el}
#       who: スコアの持ち主(#damage / @s など)、el: 属性
# @within
#   function test:action/weapon/use
#   function test:battle/enemy_ai/part/strike_damage
#   function test:damage/pre_attack
#   function test:damage/pre_magic
#   function test:enchant/weapon_damage_one
#   function test:equip/effect/magic_damage_up
execute if score #big_p test.temporary matches 100 run return 0
$scoreboard players operation #a test.big.hi = $(who) test.$(el)_damage.hi
$scoreboard players operation #a test.big.lo = $(who) test.$(el)_damage.lo
function test:big/mul_pct
$scoreboard players operation $(who) test.$(el)_damage.hi = #a test.big.hi
$scoreboard players operation $(who) test.$(el)_damage.lo = #a test.big.lo
