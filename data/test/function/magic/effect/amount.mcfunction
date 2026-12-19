#> test:magic/effect/amount
# 内部。@s のステータス ref × percent ÷ 100 + flat × 100 を #a test.big.hi / lo に入れる(負なら0)
# @context 詠唱者
# @input
#   macro {ref, percent, flat}
#       ref: ステータス名(test.status.<ref>。asset.big_stat にあれば大きな数)/ percent: 整数の% / flat: 表示の単位
# @within function test:magic/effect/amounts
$execute if data storage test: asset.big_stat.$(ref) run scoreboard players operation #a test.big.hi = @s test.status.$(ref).hi
$execute if data storage test: asset.big_stat.$(ref) run scoreboard players operation #a test.big.lo = @s test.status.$(ref).lo
scoreboard players set #big_x test.temporary 0
$execute unless data storage test: asset.big_stat.$(ref) run scoreboard players operation #big_x test.temporary = @s test.status.$(ref)
$execute unless data storage test: asset.big_stat.$(ref) run function test:big/from_int
$scoreboard players set #big_p test.temporary $(percent)
function test:big/mul_pct
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
$scoreboard players set #big_x test.temporary $(flat)
scoreboard players operation #big_x test.temporary *= #100 test.constant
function test:big/from_int
function test:big/add
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.lo 0
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.hi 0
