#> test:buff/layers/emit_big
# 内部。test:buff/layers/emit_one の、大きな数のステータス(asset.big_stat)の版。P(value)・stats・refs・add・flat は
# {hi,lo}、m は int(×10000)のまま。A・R・P+R は途中の値なので範囲を出たら断り(#bl_err)、
# 公開する合計 stats だけは test:status/compose_big と同じく上限か下限で止める
# @input
#   macro {stat, value}
#       value: 受け身の取り分 P({hi,lo})
# @within function test:buff/layers/emit_one
$execute unless data storage test: buff_layers.work.acc.$(stat) run data modify storage test: buff_layers.work.out.stats.$(stat) set value $(value)
$execute unless data storage test: buff_layers.work.acc.$(stat) run data modify storage test: buff_layers.work.out.refs.$(stat) set value $(value)
$execute unless data storage test: buff_layers.work.acc.$(stat) run data modify storage test: buff_layers.work.out.add.$(stat) set value {hi:0,lo:0}
$execute unless data storage test: buff_layers.work.acc.$(stat) run data modify storage test: buff_layers.work.out.m.$(stat) set value 0
$execute unless data storage test: buff_layers.work.acc.$(stat) run data modify storage test: buff_layers.work.out.flat.$(stat) set value {hi:0,lo:0}
$execute unless data storage test: buff_layers.work.acc.$(stat) run return 0

# A = add行の正確な合計
$data modify storage test: buff_layers.work.sumterms set from storage test: buff_layers.work.acc.$(stat).add
function test:buff/layers/sum_big
execute if score #bl_err test.buff.work matches 1 run return 0
$data modify storage test: buff_layers.work.out.add.$(stat) set from storage test: buff_layers.work.v

# R = reference_flatが立ったadd行だけの正確な合計
$data modify storage test: buff_layers.work.sumterms set from storage test: buff_layers.work.acc.$(stat).flat
function test:buff/layers/sum_big
execute if score #bl_err test.buff.work matches 1 run return 0
$data modify storage test: buff_layers.work.out.flat.$(stat) set from storage test: buff_layers.work.v

# M = m行の正確な合計(int)
$data modify storage test: buff_layers.work.sumterms set from storage test: buff_layers.work.acc.$(stat).m
function test:buff/layers/sum
execute if score #bl_err test.buff.work matches 1 run return 0
$execute store result storage test: buff_layers.work.out.m.$(stat) int 1 run scoreboard players get #bl_v test.buff.work

# refs = P + R
$data modify storage test: buff_eval.arg set value {terms:[{stat:"r",percent:10000}],flat:$(value),refs:{},big:1b}
$data modify storage test: buff_eval.arg.refs.r set from storage test: buff_layers.work.out.flat.$(stat)
function test:buff/eval/signed
execute if data storage test: buff_eval.result{ok:0b} run scoreboard players set #bl_err test.buff.work 1
execute if score #bl_err test.buff.work matches 1 run return 0
$data modify storage test: buff_layers.work.out.refs.$(stat) set value {hi:0,lo:0}
$data modify storage test: buff_layers.work.out.refs.$(stat).hi set from storage test: buff_eval.result.hi
$data modify storage test: buff_layers.work.out.refs.$(stat).lo set from storage test: buff_eval.result.lo

# stats = floor((P+A)*(10000+M)/10000)。範囲を出ても核が書く止めた値を使う
$data modify storage test: buff_eval.arg set value {terms:[{stat:"p",percent:10000},{stat:"a",percent:10000},{stat:"p",percent:0},{stat:"a",percent:0}],flat:0,refs:{p:$(value)},big:1b}
$data modify storage test: buff_eval.arg.refs.a set from storage test: buff_layers.work.out.add.$(stat)
execute store result storage test: buff_eval.arg.terms[2].percent int 1 run scoreboard players get #bl_v test.buff.work
execute store result storage test: buff_eval.arg.terms[3].percent int 1 run scoreboard players get #bl_v test.buff.work
function test:buff/eval/signed
$data modify storage test: buff_layers.work.out.stats.$(stat) set value {hi:0,lo:0}
$data modify storage test: buff_layers.work.out.stats.$(stat).hi set from storage test: buff_eval.result.hi
$data modify storage test: buff_layers.work.out.stats.$(stat).lo set from storage test: buff_eval.result.lo
