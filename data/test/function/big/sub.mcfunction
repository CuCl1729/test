#> test:big/sub
# #a から #b を引く。範囲を超えたら上限か下限で止める。
# 大きな数は test.big.hi / test.big.lo の組で、値 = hi×10000 + lo(lo はいつも 0〜9999、符号は hi だけが持つ)。
# @within
#   function test:battle/action/skill_cast/heal_target
#   function test:battle/enemy_ai/gimmick/heal
#   function test:buff/resource/apply
#   function test:buff/resource/room
#   function test:shield/absorb
#   function test:shield/absorb_rest
#   function test:status/hp/lose
#   function test:status/mp/spend
scoreboard players operation #a test.big.lo -= #b test.big.lo
scoreboard players operation #big_c test.temporary = #a test.big.lo
scoreboard players operation #big_c test.temporary /= #10000 test.constant
scoreboard players operation #a test.big.lo %= #10000 test.constant
# shortcut: #b の hi が -2147483648 のときは negate が失敗して止める側に回る。下限は hi -2147483647 なので、範囲内の値では起きない
execute store success score #big_ok test.temporary store result score #big_s test.temporary run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.hi"},{"type":"minecraft:negate","input":{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#b"},"score":"test.big.hi"}},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_c"},"score":"test.temporary"}]}
execute if score #big_ok test.temporary matches 0 if score #b test.big.hi matches ..-1 run return run function test:big/max
execute if score #big_ok test.temporary matches 0 run return run function test:big/min
scoreboard players operation #a test.big.hi = #big_s test.temporary
execute if score #a test.big.hi matches ..-2147483648 run function test:big/min
