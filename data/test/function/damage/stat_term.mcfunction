#> test:damage/stat_term
# @s の test.status.<stat> に #big_p(%)を掛けて(切り捨て)、#dmg_acc(test.big.hi / lo)に足す。#big_p が 0 なら何もしない
# @context 攻撃者
# @input
#   macro {stat}
#       atk | hp_max | def
# @within function test:damage/pre_el
execute if score #big_p test.temporary matches 0 run return 0
# ステータスはまだ32bitなので、大きな数にする(ステータスが大きな数になったら、ここを hi / lo の写しにする)
$scoreboard players operation #big_x test.temporary = @s test.status.$(stat)
function test:big/from_int
function test:big/mul_pct
scoreboard players operation #b test.big.hi = #dmg_acc test.big.hi
scoreboard players operation #b test.big.lo = #dmg_acc test.big.lo
function test:big/add
scoreboard players operation #dmg_acc test.big.hi = #a test.big.hi
scoreboard players operation #dmg_acc test.big.lo = #a test.big.lo
