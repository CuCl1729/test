#> test:magic/effect_scale
# @s test.<el>_damage(大きな数)を100で割ってから(切り捨て)、神秘 test.status.effect_damage(1万分率)を掛ける
# @context 詠唱者
# @input
#   macro {el}
#       属性
# @within function test:magic/prepare_damage
$scoreboard players operation #a test.big.hi = @s test.$(el)_damage.hi
$scoreboard players operation #a test.big.lo = @s test.$(el)_damage.lo
scoreboard players set #big_p test.temporary 100
function test:big/div_int
scoreboard players operation #big_p test.temporary = @s test.status.effect_damage
function test:big/mul_pct
$scoreboard players operation @s test.$(el)_damage.hi = #a test.big.hi
$scoreboard players operation @s test.$(el)_damage.lo = #a test.big.lo
