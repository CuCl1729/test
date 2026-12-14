#> test:buff/layers/sum_big
# 内部。test:buff/layers/sum の大きな数の版。work.sumterms(test:buff/layers/collect_row_big が積んだ h / u の係数)の
# 正確な合計を work.v = {hi,lo} に入れる。範囲を出たら #bl_err を立てる(途中の合計なので止めない)
# @within function test:buff/layers/emit_big
data modify storage test: buff_eval.arg set value {terms:[],flat:0,refs:{u:10000,h:100000000},big:1b}
data modify storage test: buff_eval.arg.terms set from storage test: buff_layers.work.sumterms
function test:buff/eval/signed
execute if data storage test: buff_eval.result{ok:0b} run scoreboard players set #bl_err test.buff.work 1
data modify storage test: buff_layers.work.v set value {hi:0,lo:0}
execute if data storage test: buff_eval.result{ok:1b} run data modify storage test: buff_layers.work.v.hi set from storage test: buff_eval.result.hi
execute if data storage test: buff_eval.result{ok:1b} run data modify storage test: buff_layers.work.v.lo set from storage test: buff_eval.result.lo
