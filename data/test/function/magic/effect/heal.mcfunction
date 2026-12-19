#> test:magic/effect/heal
# @s を #heal_r(test:magic/effect/amounts が求めた量)だけ回復する
# @context 回復する対象
# @within
#   function test:battle/action/skill_cast/heal_target
#   function test:magic/aoe/apply
#   function test:magic/cont/self_tick
#   function test:magic/self/cast
scoreboard players operation #b test.big.hi = #heal_r test.big.hi
scoreboard players operation #b test.big.lo = #heal_r test.big.lo
function test:status/hp/heal
