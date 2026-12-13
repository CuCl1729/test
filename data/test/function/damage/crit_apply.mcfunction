#> test:damage/crit_apply
# #victim の属性ダメージに会心ダメージ(#damage test.status.crit_damage %)を掛ける
# @input
#   macro {type}
#       fire | water | wood | metal | earth | physics
# @within function test:damage/crit
$scoreboard players operation #a test.big.hi = #victim test.$(type)_damage.hi
$scoreboard players operation #a test.big.lo = #victim test.$(type)_damage.lo
scoreboard players operation #big_p test.temporary = #damage test.status.crit_damage
function test:big/mul_pct
$scoreboard players operation #victim test.$(type)_damage.hi = #a test.big.hi
$scoreboard players operation #victim test.$(type)_damage.lo = #a test.big.lo
