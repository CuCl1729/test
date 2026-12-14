#> test:buff/prepare/width
# 内部。行のステータスが大きな数(asset.big_stat)なら、核に結果を {hi,lo} で出させる
# @input
#   macro {stat}
#       行のステータス名
# @within function test:buff/prepare/value
$execute if data storage test: asset.big_stat.$(stat) run data modify storage test: buff_eval.arg.big set value 1b
