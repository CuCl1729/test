#> test:big/text_body
# 内部。text と text_int の本体。#big_frac_on が 0 なら小数部を出さない
# @within
#   function test:big/text
#   function test:big/text_int
data modify storage test: big.fmt set value {s:"",g3:"",g2:"",g1:"",g0:"",f:""}
scoreboard players operation #big_h test.temporary = #a test.big.hi
scoreboard players operation #big_l test.temporary = #a test.big.lo
execute if score #big_h test.temporary matches ..-1 run function test:big/text_abs
# 整数部 = hi×100 + lo÷100。その下3桁は (hi mod 10)×100 + lo÷100 で、残りの桁は hi÷10
scoreboard players operation #big_f test.temporary = #big_l test.temporary
scoreboard players operation #big_f test.temporary %= #100 test.constant
scoreboard players operation #big_l test.temporary /= #100 test.constant
scoreboard players operation #big_g test.temporary = #big_h test.temporary
scoreboard players operation #big_g test.temporary %= #10 test.constant
scoreboard players operation #big_g test.temporary *= #100 test.constant
scoreboard players operation #big_g test.temporary += #big_l test.temporary
scoreboard players operation #big_h test.temporary /= #10 test.constant
scoreboard players set #big_lead test.temporary 0
execute store result score #big_n test.temporary run compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_h"},"score":"test.temporary"},"right":1000000},"right":1000}
function test:big/text_group {k:"g3"}
execute store result score #big_n test.temporary run compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_h"},"score":"test.temporary"},"right":1000},"right":1000}
function test:big/text_group {k:"g2"}
execute store result score #big_n test.temporary run compute default integer {"type":"minecraft:floor_mod","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_h"},"score":"test.temporary"},"right":1000}
function test:big/text_group {k:"g1"}
scoreboard players operation #big_n test.temporary = #big_g test.temporary
execute if score #big_lead test.temporary matches 0 run scoreboard players set #big_lead test.temporary 2
execute if score #big_frac_on test.temporary matches 0 if score #big_lead test.temporary matches 2 if score #big_g test.temporary matches 0 run data modify storage test: big.fmt.s set value ""
function test:big/text_group {k:"g0"}
function test:big/text_frac
function test:big/text_join with storage test: big.fmt
