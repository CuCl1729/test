#> test:debug/trace/damage/element
# #victim の属性ダメージを文字にして storage test: debug_damage.<type> に入れる
# @input
#   macro {type}
#       fire | water | wood | metal | earth | physics
# @within function test:debug/trace/damage/result
$scoreboard players operation #a test.big.hi = #victim test.$(type)_damage.hi
$scoreboard players operation #a test.big.lo = #victim test.$(type)_damage.lo
function test:big/text
$data modify storage test: debug_damage.$(type) set from storage test: big.text
