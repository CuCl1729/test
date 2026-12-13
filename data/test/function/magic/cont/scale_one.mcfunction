#> test:magic/cont/scale_one
# その属性のダメージ(大きな数)を1パルスぶんに縮め、割り切れないぶんを本体に持ち越す
# @context 持続物の本体
# @input
#   macro {ch}
#       属性の名前(fire / water / wood / metal / earth)
# @within function test:magic/cont/scale
$execute unless score @s test.magic.frac.$(ch) matches -2147483648..2147483647 run scoreboard players set @s test.magic.frac.$(ch) 0

# ダメージ × period + 持ち越し を 20 で割り、余りを次へ持ち越す
# shortcut: × period は test:big/mul_pct(period×100 %)で掛けるので、period が 2000 tick を超えると上限で止まる。そこまで長い間隔を使うようになったら掛け方を変える
$scoreboard players operation #a test.big.hi = #damage test.$(ch)_damage.hi
$scoreboard players operation #a test.big.lo = #damage test.$(ch)_damage.lo
scoreboard players operation #big_p test.temporary = #cont_period test.temporary
scoreboard players operation #big_p test.temporary *= #100 test.constant
function test:big/mul_pct
$scoreboard players operation #big_x test.temporary = @s test.magic.frac.$(ch)
scoreboard players operation #b test.big.hi = #big_x test.temporary
scoreboard players operation #b test.big.hi /= #10000 test.constant
scoreboard players operation #b test.big.lo = #big_x test.temporary
scoreboard players operation #b test.big.lo %= #10000 test.constant
function test:big/add
scoreboard players set #big_p test.temporary 20
function test:big/div_int
$scoreboard players operation @s test.magic.frac.$(ch) = #big_r test.temporary
$scoreboard players operation #damage test.$(ch)_damage.hi = #a test.big.hi
$scoreboard players operation #damage test.$(ch)_damage.lo = #a test.big.lo
