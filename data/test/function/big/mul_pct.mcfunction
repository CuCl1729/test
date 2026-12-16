#> test:big/mul_pct
# #a に #big_p test.temporary(%)を掛ける。答えは小さい方へ切り捨てで、範囲を超えたら上限か下限で止める。
# 大きな数は test.big.hi / test.big.lo の組で、値 = hi×10000 + lo(lo はいつも 0〜9999、符号は hi だけが持つ)。
# 値×p÷100 = (hi÷100)×p×10000 + s、s = (hi mod 100)×p×100 + (lo×p÷100)。s は p が ±200000(2000倍)までなら32bitに収まる
# shortcut: p がそれより大きいと、答えが範囲内でも止める側に回る。そこまで大きい倍率が要るようになったら、s をもう1段分ける
# @within
#   function test:asset/**
#   function test:buff/**
#   function test:consumable/**
#   function test:damage/**
#   function test:equip/**
#   function test:magic/**
execute store success score #big_ok test.temporary store result score #big_s test.temporary run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_mod","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.hi"},"right":100},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_p"},"score":"test.temporary"},100]},{"type":"minecraft:floor_div","left":{"type":"minecraft:mul","inputs":[{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.lo"},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_p"},"score":"test.temporary"}]},"right":100}]}
execute if score #big_ok test.temporary matches 0 run return run function test:big/mul_over
# (hi÷100)×p は入れ子の中で32bitを超えることがあるので、hi÷100 を半分ずつに分けて掛け、足し算(途中は64bit)でまとめる
execute store success score #big_ok test.temporary store result score #big_c test.temporary run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:mul","inputs":[{"type":"minecraft:floor_div","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.hi"},"right":200},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_p"},"score":"test.temporary"}]},{"type":"minecraft:mul","inputs":[{"type":"minecraft:sub","left":{"type":"minecraft:floor_div","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.hi"},"right":100},"right":{"type":"minecraft:floor_div","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.hi"},"right":200}},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_p"},"score":"test.temporary"}]},{"type":"minecraft:floor_div","left":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_s"},"score":"test.temporary"},"right":10000}]}
execute if score #big_ok test.temporary matches 0 run return run function test:big/mul_over
scoreboard players operation #a test.big.hi = #big_c test.temporary
scoreboard players operation #a test.big.lo = #big_s test.temporary
scoreboard players operation #a test.big.lo %= #10000 test.constant
execute if score #a test.big.hi matches ..-2147483648 run function test:big/min
