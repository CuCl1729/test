#> test:magic/effect/shield
# @s に #shield_r(test:magic/effect/amounts が求めた量)のシールドを #shield_dur 秒で足す(プレイヤーだけ)
# @context 掛けられる人
# @within
#   function test:battle/action/skill_cast/shield_target
#   function test:magic/aoe/apply
#   function test:magic/cont/self_tick
#   function test:magic/self/cast
scoreboard players operation #b test.big.hi = #shield_r test.big.hi
scoreboard players operation #b test.big.lo = #shield_r test.big.lo
scoreboard players operation #shield_sec test.temporary = #shield_dur test.temporary
return run function test:shield/add
