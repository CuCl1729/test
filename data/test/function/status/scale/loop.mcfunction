#> test:status/scale/loop
# 内部。storage test: status_scale.queue の変換ルールを1件ずつ処理して #scale_acc test.big.hi / lo に足す。
# 全部成功したら 1、1件でも失敗したら 0 を返す
# @context プレイヤー
# @within
#   function test:consumable/heal
#   function test:status/scale/loop
#   function test:status/scale/sum
execute unless data storage test: status_scale.queue[-1] run return 1
data modify storage test: status_scale.entry set from storage test: status_scale.queue[-1]
data remove storage test: status_scale.queue[-1]
execute store result score #scale_ok test.buff.work run function test:status/scale/term with storage test: status_scale.entry
execute if score #scale_ok test.buff.work matches 0 run return 0
return run function test:status/scale/loop
