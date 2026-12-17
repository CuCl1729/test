#> test:damage/pre_magic_atk_read
# @s の test.status.<stat>(大きな数)を #a に読む
# @context 詠唱者
# @input
#   macro {stat}
#       atk | hp_max | mp_max | def
# @within function test:damage/pre_magic_atk
$execute store result score #a test.big.hi run scoreboard players get @s test.status.$(stat).hi
$execute store result score #a test.big.lo run scoreboard players get @s test.status.$(stat).lo
