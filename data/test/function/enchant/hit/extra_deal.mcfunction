#> test:enchant/hit/extra_deal
# 防御と耐性は掛ける(test:damage/def_rate・type_scale。攻撃側の貫通は今の #damage のもの)。会心は掛けない
# @context 相手
# @input
#   macro {type}
#       属性
#   score #a test.big.{hi,lo}
#       ダメージ(内部の値)
# @within
#   function test:enchant/fx/kind/damage
#   function test:enchant/hit/extra_one

$scoreboard players operation #victim test.$(type)_damage.hi = #a test.big.hi
$scoreboard players operation #victim test.$(type)_damage.lo = #a test.big.lo
function test:damage/def_rate
$function test:damage/type_scale {type:"$(type)"}
$scoreboard players operation #b test.big.hi = #victim test.$(type)_damage.hi
$scoreboard players operation #b test.big.lo = #victim test.$(type)_damage.lo
function test:status/hp/lose
execute if score @s test.status.alive matches 0 run function test:damage/kill
