#> test:buff/resource/value
# 内部。storage test: <p> の段の値(回復・消耗の量)を #b test.big.hi / .lo に読む。{hi,lo} でも、古い int でも読める。
# 負の値は0にする
# @input
#   macro {p}
#       storage test: の中の場所
# @within
#   function test:buff/resource/credit_sum
#   function test:buff/resource/mitigate_unit
#   function test:buff/resource/unit
scoreboard players set #b test.big.hi 0
scoreboard players set #b test.big.lo 0
$execute if data storage test: $(p).hi store result score #b test.big.hi run data get storage test: $(p).hi
$execute if data storage test: $(p).hi store result score #b test.big.lo run data get storage test: $(p).lo
$execute unless data storage test: $(p).hi store result score #big_x test.temporary run data get storage test: $(p)
$execute unless data storage test: $(p).hi run function test:buff/resource/value_int
execute if score #b test.big.hi matches ..-1 run scoreboard players set #b test.big.lo 0
execute if score #b test.big.hi matches ..-1 run scoreboard players set #b test.big.hi 0
