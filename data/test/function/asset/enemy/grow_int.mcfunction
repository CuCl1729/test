#> test:asset/enemy/grow_int
# 普通の整数の #enemy <obj> をレベルの割合だけ増やす(切り捨て。桁あふれは生成スクリプトが調べる)
# @input
#   macro {id, key, obj}
#       敵のid / growth のキー / スコアの名前
# @within function test:asset/enemy/grow
$function test:asset/enemy/grow_pct {id:"$(id)",key:"$(key)"}
$scoreboard players operation #enemy $(obj) *= #big_p test.temporary
$scoreboard players operation #enemy $(obj) /= #100 test.constant
