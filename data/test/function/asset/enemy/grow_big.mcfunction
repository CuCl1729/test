#> test:asset/enemy/grow_big
# 大きな数(hi/lo)の #enemy test.status.<obj> をレベルの割合だけ増やす
# @input
#   macro {id, key, obj}
#       敵のid / growth のキー / test.status. の後ろの名前
# @within function test:asset/enemy/grow
$function test:asset/enemy/grow_pct {id:"$(id)",key:"$(key)"}
$scoreboard players operation #a test.big.hi = #enemy test.status.$(obj).hi
$scoreboard players operation #a test.big.lo = #enemy test.status.$(obj).lo
function test:big/mul_pct
$scoreboard players operation #enemy test.status.$(obj).hi = #a test.big.hi
$scoreboard players operation #enemy test.status.$(obj).lo = #a test.big.lo
