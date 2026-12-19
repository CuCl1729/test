#> test:status/scale/apply_big
# 内部。大きな数のステータスの #passive_p test.big.hi / lo に、to 向けの stat_scale 変換分をすべて足す。
# 成功したら 1、失敗したら 0 を返す
# @context プレイヤー
# @input
#   macro {to}
#       加算先ステータス名
# @within
#   function test:consumable/heal
#   function test:status/passive_big
scoreboard players operation #scale_acc test.big.hi = #passive_p test.big.hi
scoreboard players operation #scale_acc test.big.lo = #passive_p test.big.lo
$execute store result score #scale_ok test.buff.work run function test:status/scale/sum {to:"$(to)"}
execute if score #scale_ok test.buff.work matches 0 run return 0
scoreboard players operation #passive_p test.big.hi = #scale_acc test.big.hi
scoreboard players operation #passive_p test.big.lo = #scale_acc test.big.lo
return 1
