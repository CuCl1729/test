#> test:big/migrate/split
# hi = 値÷10000、lo = 値を10000で割った余り(どちらも床。-1 は hi -1, lo 9999)
# @input
#   macro {n}
#       古い得点の名前
# @within function test:big/migrate/one

$scoreboard players operation #big_x test.temporary = @s $(n)
function test:big/from_int
$scoreboard players operation @s $(n).hi = #a test.big.hi
$scoreboard players operation @s $(n).lo = #a test.big.lo
