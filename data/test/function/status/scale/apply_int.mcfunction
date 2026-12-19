#> test:status/scale/apply_int
# 内部。32bitステータスの #passive_p test.buff.work に、to 向けの stat_scale 変換分をすべて足す。
# 途中の加算は大きな数で行い、最後に32bitに収まるか検査する。成功したら 1、失敗したら 0 を返す
# @context プレイヤー
# @input
#   macro {to}
#       加算先ステータス名
# @within
#   function test:consumable/heal
#   function test:status/passive
scoreboard players operation #big_x test.temporary = #passive_p test.buff.work
function test:big/from_int
scoreboard players operation #scale_acc test.big.hi = #a test.big.hi
scoreboard players operation #scale_acc test.big.lo = #a test.big.lo
$execute store result score #scale_ok test.buff.work run function test:status/scale/sum {to:"$(to)"}
execute if score #scale_ok test.buff.work matches 0 run return 0
scoreboard players operation #a test.big.hi = #scale_acc test.big.hi
scoreboard players operation #a test.big.lo = #scale_acc test.big.lo
function test:big/to_int
execute if score #big_ok test.temporary matches 0 run return 0
scoreboard players operation #passive_p test.buff.work = #big_x test.temporary
return 1
