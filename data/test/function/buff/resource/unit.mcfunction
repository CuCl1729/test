#> test:buff/resource/unit
# 内部。マクロ {i:<宣言された行の添字>}。rest を削りながら、選ばれた単位の値(負は0)を #br_sum(大きな数)へ足す。
# 足し算は上限で止まるので桁あふれしない(容量で切るのは test:buff/resource/apply)
# @input
#   macro {i}
# @within
#   function test:buff/resource/apply
#   function test:buff/resource/unit

data modify storage test: buff_resource.unit set from storage test: buff_resource.rest[0]
data remove storage test: buff_resource.rest[0]

$function test:buff/resource/value {p:"buff_resource.unit.eff.effects[$(i)].value"}
scoreboard players operation #a test.big.hi = #br_sum test.big.hi
scoreboard players operation #a test.big.lo = #br_sum test.big.lo
function test:big/add
scoreboard players operation #br_sum test.big.hi = #a test.big.hi
scoreboard players operation #br_sum test.big.lo = #a test.big.lo

execute if data storage test: buff_resource.rest[0] run function test:buff/resource/unit with storage test: buff_resource.arg
