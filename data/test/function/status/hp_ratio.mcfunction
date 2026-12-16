#> test:status/hp_ratio
# 今のHP ÷ 最大HP を #hp_digits test.temporary 桁(1 なら10倍、2 なら100倍)の整数にして #hp_ratio test.temporary に入れる
# (小さい方へ切り捨て)。最大HPが0以下なら #hp_ratio は触らない(呼ぶ側が既定値を入れておく)。
# 読んだ値は #hp_c / #hp_m(test.big.hi / .lo)に残す(HPバーが使う)
# shortcut: 最大HPが内部で1億以上のときは上の桁(hi)どうしの近似(誤差は最大で1%ほど)。正確な割合が要るようになったら桁を分けて割る
# @context HPを持つ相手
# @within
#   function test:battle/enemy_ai/decide
#   function test:boss/bar_set
#   function test:consumable/heal
#   function test:status/hp_display_tick
execute store result score #hp_c test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #hp_c test.big.lo run scoreboard players get @s test.status.hp.lo
execute store result score #hp_m test.big.hi run scoreboard players get @s test.status.hp_max.hi
execute store result score #hp_m test.big.lo run scoreboard players get @s test.status.hp_max.lo
execute if score #hp_m test.big.hi matches ..-1 run return 0
execute if score #hp_m test.big.hi matches 0 if score #hp_m test.big.lo matches ..0 run return 0

# 最大HPが1億以上: hi どうしで割る(hi は 1万以上なので、÷10 / ÷100 しても0にならない)
scoreboard players set #hp_div test.temporary 10
execute if score #hp_digits test.temporary matches 2 run scoreboard players set #hp_div test.temporary 100
execute if score #hp_m test.big.hi matches 10000.. run scoreboard players operation #hp_ratio test.temporary = #hp_m test.big.hi
execute if score #hp_m test.big.hi matches 10000.. run scoreboard players operation #hp_ratio test.temporary /= #hp_div test.temporary
execute if score #hp_m test.big.hi matches 10000.. run scoreboard players operation #hp_div test.temporary = #hp_ratio test.temporary
execute if score #hp_m test.big.hi matches 10000.. run scoreboard players operation #hp_ratio test.temporary = #hp_c test.big.hi
execute if score #hp_m test.big.hi matches 10000.. run return run scoreboard players operation #hp_ratio test.temporary /= #hp_div test.temporary

# 最大HPが1億未満: 32bitで正確に割る。今のHPは1億未満で止め(それでも最大HP以上なので割合は変わらない)、
# 商と、余りを10倍して割る桁を1つか2つ足す(余り×10 は10億未満で32bitに収まる)
scoreboard players operation #hp_m_i test.temporary = #hp_m test.big.hi
scoreboard players operation #hp_m_i test.temporary *= #10000 test.constant
scoreboard players operation #hp_m_i test.temporary += #hp_m test.big.lo
scoreboard players set #hp_c_i test.temporary 99999999
execute if score #hp_c test.big.hi matches ..9999 run scoreboard players operation #hp_c_i test.temporary = #hp_c test.big.hi
execute if score #hp_c test.big.hi matches ..9999 run scoreboard players operation #hp_c_i test.temporary *= #10000 test.constant
execute if score #hp_c test.big.hi matches ..9999 run scoreboard players operation #hp_c_i test.temporary += #hp_c test.big.lo
scoreboard players operation #hp_ratio test.temporary = #hp_c_i test.temporary
scoreboard players operation #hp_ratio test.temporary /= #hp_m_i test.temporary
# 商がとても大きいとき(最大HPがごく小さい)は、桁を足しても32bitに収まるよう止める
execute if score #hp_ratio test.temporary matches 10001.. run scoreboard players set #hp_ratio test.temporary 10000
scoreboard players operation #hp_c_i test.temporary %= #hp_m_i test.temporary
function test:status/hp_ratio_digit
execute if score #hp_digits test.temporary matches 2 run function test:status/hp_ratio_digit
