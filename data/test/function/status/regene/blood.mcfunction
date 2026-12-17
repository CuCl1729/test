#> test:status/regene/blood
# #b(HP回復量)に、最大MPが0になる前のMP回復速度 test.status.mp_regene を足す
# @context プレイヤー
# @within
#   function test:consumable/heal
#   function test:status/regene/hp
scoreboard players operation #a test.big.hi = #b test.big.hi
scoreboard players operation #a test.big.lo = #b test.big.lo
execute store result score #b test.big.hi run scoreboard players get @s test.status.mp_regene.hi
execute store result score #b test.big.lo run scoreboard players get @s test.status.mp_regene.lo
function test:big/add
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
