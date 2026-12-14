#> test:buff/layers/collect_row_big
# 内部。大きな数のステータス(asset.big_stat)の add 行。value は {hi,lo} なので、hi を参照 h(= 10000×10000)、
# lo を参照 u(= 10000)の係数として積む。合計は Σ(hi×10000 + lo) になる(test:buff/layers/sum_big が h も渡す)
# @input
#   macro {stat}
# @within function test:buff/layers/collect_row_one
$execute unless data storage test: buff_layers.work.acc.$(stat) run data modify storage test: buff_layers.work.acc.$(stat) set value {add:[],flat:[],m:[]}
data modify storage test: buff_layers.work.hl set value [{stat:"h",percent:0},{stat:"u",percent:0}]
execute store result storage test: buff_layers.work.hl[0].percent int 1 run data get storage test: buff_layers.work.row.value.hi
execute store result storage test: buff_layers.work.hl[1].percent int 1 run data get storage test: buff_layers.work.row.value.lo
$data modify storage test: buff_layers.work.acc.$(stat).add append from storage test: buff_layers.work.hl[]
$execute if data storage test: buff_layers.work.row{reference_flat:1b} run data modify storage test: buff_layers.work.acc.$(stat).flat append from storage test: buff_layers.work.hl[]
