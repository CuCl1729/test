#> test:magic/effect/heal
# @within
#   function test:battle/action/skill_cast/heal_target
#   function test:magic/aoe/apply
#   function test:magic/cont/self_tick
#   function test:magic/effect/heal
#   function test:magic/self/cast
execute unless score @s test.repeat matches 0.. store result score #heal test.temporary run data get storage test: magic.player.heal.power

# 1回の回復量 = 毎秒の回復量 × effect_damage ÷ 10000(大きな数。相手ごとの最初の1回で求め、#heal_r に控える)
execute unless score @s test.repeat matches 0.. run function test:magic/effect/heal_amount
scoreboard players operation #b test.big.hi = #heal_r test.big.hi
scoreboard players operation #b test.big.lo = #heal_r test.big.lo
function test:status/hp/heal
scoreboard players add @s test.repeat 1

execute if score @s test.repeat <= #heal test.temporary run function test:magic/effect/heal
