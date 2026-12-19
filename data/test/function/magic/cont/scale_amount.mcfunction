#> test:magic/cont/scale_amount
# 回復量・シールド量(#<key>_r。1秒あたり)を1パルスぶんに縮め、割り切れないぶんを本体に持ち越す。
# 量が1・間隔1tick なら、20回ぶんでちょうど1になる
# @context 持続物の本体
# @input
#   macro {key}
#       heal / shield
# @within function test:magic/cont/scale
$execute unless data storage test: magic.player.$(key) run return 0
$execute unless score @s test.magic.frac.$(key) matches -2147483648..2147483647 run scoreboard players set @s test.magic.frac.$(key) 0

# 量 × period + 持ち越し を 20 で割り、余りを次へ持ち越す(test:magic/cont/scale_one と同じ)
$scoreboard players operation #a test.big.hi = #$(key)_r test.big.hi
$scoreboard players operation #a test.big.lo = #$(key)_r test.big.lo
scoreboard players operation #big_p test.temporary = #cont_period test.temporary
scoreboard players operation #big_p test.temporary *= #100 test.constant
function test:big/mul_pct
$scoreboard players operation #big_x test.temporary = @s test.magic.frac.$(key)
scoreboard players operation #b test.big.hi = #big_x test.temporary
scoreboard players operation #b test.big.hi /= #10000 test.constant
scoreboard players operation #b test.big.lo = #big_x test.temporary
scoreboard players operation #b test.big.lo %= #10000 test.constant
function test:big/add
scoreboard players set #big_p test.temporary 20
function test:big/div_int
$scoreboard players operation @s test.magic.frac.$(key) = #big_r test.temporary
$scoreboard players operation #$(key)_r test.big.hi = #a test.big.hi
$scoreboard players operation #$(key)_r test.big.lo = #a test.big.lo
