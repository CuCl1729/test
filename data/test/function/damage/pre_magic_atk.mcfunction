#> test:damage/pre_magic_atk
# 攻撃力 × #magic_atk_rate %(切り捨て)を、選択中の属性の @s test.<属性>_damage に足す
# @context 詠唱者
# @within function test:damage/pre_magic

execute store result score #a test.big.hi run scoreboard players get @s test.status.atk.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.atk.lo
scoreboard players operation #big_p test.temporary = #magic_atk_rate test.temporary
function test:big/mul_pct
scoreboard players operation #magic_atk_bonus test.big.hi = #a test.big.hi
scoreboard players operation #magic_atk_bonus test.big.lo = #a test.big.lo
execute if data storage test: magic.player{effect:["fire"]} run function test:damage/pre_magic_atk_add {el:"fire"}
execute if data storage test: magic.player{effect:["water"]} run function test:damage/pre_magic_atk_add {el:"water"}
execute if data storage test: magic.player{effect:["wood"]} run function test:damage/pre_magic_atk_add {el:"wood"}
execute if data storage test: magic.player{effect:["metal"]} run function test:damage/pre_magic_atk_add {el:"metal"}
execute if data storage test: magic.player{effect:["earth"]} run function test:damage/pre_magic_atk_add {el:"earth"}
