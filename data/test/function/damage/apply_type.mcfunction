#> test:damage/apply_type
#
# 指定した属性(type)について、抵抗力・ダメージ増加率・防御係数を適用し、
# 対象のHPを減算する。damage/ から属性ごとに呼び出される。
# @input
#   macro {type}
#       fire | water | wood | metal | earth | physics
# @within function test:damage/

# 0 は何を掛けても 0 なので計算を省く
$execute if score #victim test.$(type)_damage.hi matches 0 if score #victim test.$(type)_damage.lo matches 0 run return 0
$function test:damage/type_scale {type:"$(type)"}

# HPも大きな数なので、そのまま引く(0を下回ったら test:status/hp/lose の中の sync が0にする)
$scoreboard players operation #b test.big.hi = #victim test.$(type)_damage.hi
$scoreboard players operation #b test.big.lo = #victim test.$(type)_damage.lo
function test:status/hp/lose
