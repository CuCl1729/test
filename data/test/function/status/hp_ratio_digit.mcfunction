#> test:status/hp_ratio_digit
# 内部。test:status/hp_ratio の割り算を1桁進める(#hp_ratio を10倍して、余り×10 ÷ 最大HP を足す)
# @within
#   function test:consumable/heal
#   function test:status/hp_ratio
scoreboard players operation #hp_ratio test.temporary *= #10 test.constant
scoreboard players operation #hp_c_i test.temporary *= #10 test.constant
scoreboard players operation #hp_d test.temporary = #hp_c_i test.temporary
scoreboard players operation #hp_d test.temporary /= #hp_m_i test.temporary
scoreboard players operation #hp_ratio test.temporary += #hp_d test.temporary
scoreboard players operation #hp_c_i test.temporary %= #hp_m_i test.temporary
