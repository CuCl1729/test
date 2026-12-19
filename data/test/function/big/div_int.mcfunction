#> test:big/div_int
# #a を正の整数 #big_p test.temporary で割る(小さい方へ切り捨て)。余りを #big_r test.temporary に入れる。
# 大きな数は test.big.hi / test.big.lo の組で、値 = hi×10000 + lo(lo はいつも 0〜9999、符号は hi だけが持つ)。
# 割る数は 1〜214748(余り×10000 + lo が32bitに収まる範囲)
# @within
#   function test:magic/cont/scale_amount
#   function test:magic/cont/scale_one
#   function test:magic/effect_scale
scoreboard players operation #big_r test.temporary = #a test.big.hi
scoreboard players operation #big_r test.temporary %= #big_p test.temporary
scoreboard players operation #a test.big.hi /= #big_p test.temporary
scoreboard players operation #big_r test.temporary *= #10000 test.constant
scoreboard players operation #big_r test.temporary += #a test.big.lo
scoreboard players operation #a test.big.lo = #big_r test.temporary
scoreboard players operation #a test.big.lo /= #big_p test.temporary
scoreboard players operation #big_r test.temporary %= #big_p test.temporary
