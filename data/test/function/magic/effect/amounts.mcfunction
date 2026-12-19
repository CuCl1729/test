#> test:magic/effect/amounts
# この詠唱(magic.player)の回復量とシールド量を、@s の今のステータスから求める。
# 量 = ステータス ref × percent ÷ 100 + flat × 100(大きな数)。継続なら1秒あたりの量で、パルスごとに test:magic/cont/scale が縮める。
# 結果は #heal_r / #shield_r test.big.hi / lo と、シールドの秒数 #shield_dur test.temporary(その効果が無ければ0)
# @context 詠唱者(量の元になるステータスを持つ人)
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_self
#   function test:magic/aoe/cast_body
#   function test:magic/beam/prepare
#   function test:magic/cont/self_tick
#   function test:magic/self/cast
scoreboard players set #a test.big.hi 0
scoreboard players set #a test.big.lo 0
execute if data storage test: magic.player.heal run function test:magic/effect/amount with storage test: magic.player.heal
scoreboard players operation #heal_r test.big.hi = #a test.big.hi
scoreboard players operation #heal_r test.big.lo = #a test.big.lo

scoreboard players set #a test.big.hi 0
scoreboard players set #a test.big.lo 0
execute if data storage test: magic.player.shield run function test:magic/effect/amount with storage test: magic.player.shield
scoreboard players operation #shield_r test.big.hi = #a test.big.hi
scoreboard players operation #shield_r test.big.lo = #a test.big.lo
execute store result score #shield_dur test.temporary run data get storage test: magic.player.shield.duration
