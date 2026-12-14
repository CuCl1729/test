#> test:buff/resource/write
# 内部。マクロ {resource:"hp"|"mp"}。まとめた結果 #br_new(test.big.hi / .lo)を @s へ一度だけ書く
# @input
#   macro {resource}
# @within function test:buff/resource/apply

$scoreboard players operation @s test.status.$(resource).hi = #br_new test.big.hi
$scoreboard players operation @s test.status.$(resource).lo = #br_new test.big.lo
function test:status/hp/sync
