#> test:big/text_abs
# 内部。text で、負の値を符号と絶対値に分ける(値 = hi×10000 + lo なので、lo が 0 でなければ hi を1つ繰り下げる)
# @within function test:big/text_body
data modify storage test: big.fmt.s set value "-"
scoreboard players operation #big_h test.temporary *= #-1 test.constant
execute if score #big_l test.temporary matches 0 run return 0
scoreboard players remove #big_h test.temporary 1
scoreboard players operation #big_l test.temporary *= #-1 test.constant
scoreboard players add #big_l test.temporary 10000
