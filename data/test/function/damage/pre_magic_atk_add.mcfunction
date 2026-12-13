#> test:damage/pre_magic_atk_add
# @s test.<el>_damage に #magic_atk_bonus(test.big.hi / lo)を足す
# @context 詠唱者
# @input
#   macro {el}
#       属性
# @within function test:damage/pre_magic_atk
$scoreboard players operation #a test.big.hi = @s test.$(el)_damage.hi
$scoreboard players operation #a test.big.lo = @s test.$(el)_damage.lo
scoreboard players operation #b test.big.hi = #magic_atk_bonus test.big.hi
scoreboard players operation #b test.big.lo = #magic_atk_bonus test.big.lo
function test:big/add
$scoreboard players operation @s test.$(el)_damage.hi = #a test.big.hi
$scoreboard players operation @s test.$(el)_damage.lo = #a test.big.lo
