#> test:buff/migrate_big/value
# 内部。storage test: <p> の int を大きな数 {hi,lo} に置き換える(hi = floor(値÷10000)、lo = 値 mod 10000)。
# もう {hi,lo} なら何もしない
# @input
#   macro {p}
#       storage test: の中の場所
# @within
#   function test:buff/migrate_big/ref_one
#   function test:buff/migrate_big/row
#   function test:buff/migrate_big/row_one
#   function test:buff/migrate_big/unit
$execute if data storage test: $(p).hi run return 0
$execute store result score #big_x test.temporary run data get storage test: $(p)
function test:big/from_int
$data modify storage test: $(p) set value {hi:0,lo:0}
$execute store result storage test: $(p).hi int 1 run scoreboard players get #a test.big.hi
$execute store result storage test: $(p).lo int 1 run scoreboard players get #a test.big.lo
