#> test:buff/runtime/commit_big
# 内部。test:buff/runtime/commit_one の、大きな数のステータス(asset.big_stat)の版。add・flat・stats は {hi,lo}、m は int
# @context 受け手
# @input
#   macro {stat}
#       ステータス名
# @within function test:buff/runtime/commit_one
$execute store result score @s test.buff.$(stat).hi run data get storage test: buff_layers.result.add.$(stat).hi
$execute store result score @s test.buff.$(stat).lo run data get storage test: buff_layers.result.add.$(stat).lo
$execute store result score @s test.buff.m.$(stat) run data get storage test: buff_layers.result.m.$(stat)
$execute store result score @s test.buff.flat.$(stat).hi run data get storage test: buff_layers.result.flat.$(stat).hi
$execute store result score @s test.buff.flat.$(stat).lo run data get storage test: buff_layers.result.flat.$(stat).lo
$execute store result score @s test.status.$(stat).hi run data get storage test: buff_layers.result.stats.$(stat).hi
$execute store result score @s test.status.$(stat).lo run data get storage test: buff_layers.result.stats.$(stat).lo
