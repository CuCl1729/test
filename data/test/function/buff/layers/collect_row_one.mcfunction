#> test:buff/layers/collect_row_one
# modeごとにacc.<stat>.add/flat/mへ積む。mはreference_flatが立っていてもflatへは入れない(仕様通り)
# @input
#   macro {stat, value}
# @within function test:buff/layers/collect_row_loop
$execute if data storage test: asset.big_stat.$(stat) if data storage test: buff_layers.work.row{mode:"add"} run return run function test:buff/layers/collect_row_big {stat:"$(stat)"}
$execute unless data storage test: buff_layers.work.acc.$(stat) run data modify storage test: buff_layers.work.acc.$(stat) set value {add:[],flat:[],m:[]}
$execute if data storage test: buff_layers.work.row{mode:"add"} run data modify storage test: buff_layers.work.acc.$(stat).add append value {stat:"u",percent:$(value)}
$execute if data storage test: buff_layers.work.row{mode:"add",reference_flat:1b} run data modify storage test: buff_layers.work.acc.$(stat).flat append value {stat:"u",percent:$(value)}
$execute if data storage test: buff_layers.work.row{mode:"m"} run data modify storage test: buff_layers.work.acc.$(stat).m append value {stat:"u",percent:$(value)}
