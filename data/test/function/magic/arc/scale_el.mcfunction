#> test:magic/arc/scale_el
# who の test.<el>_damage.hi / lo を #arc_p %にする
# @input
#   macro {who, el}
# @within function test:magic/arc/scale
$scoreboard players operation #a test.big.hi = $(who) test.$(el)_damage.hi
$scoreboard players operation #a test.big.lo = $(who) test.$(el)_damage.lo
scoreboard players operation #big_p test.temporary = #arc_p test.temporary
function test:big/mul_pct
$scoreboard players operation $(who) test.$(el)_damage.hi = #a test.big.hi
$scoreboard players operation $(who) test.$(el)_damage.lo = #a test.big.lo
