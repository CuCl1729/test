#> test:enchant/fx/shield_add
# @context 武器の持ち主
# @input
#   macro {percent, seconds}
# @within function test:enchant/fx/kind/shield

execute store result score #a test.big.hi run scoreboard players get @s test.status.hp_max.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.hp_max.lo
$scoreboard players set #big_p test.temporary $(percent)
function test:big/mul_pct
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
$scoreboard players set #shield_sec test.temporary $(seconds)
function test:shield/add
