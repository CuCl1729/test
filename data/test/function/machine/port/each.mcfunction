#> test:machine/port/each
# 全部の搬入口(machine_work.inputs)の位置で、test:machine/<fn> を storage test: machine_work.port_arg を引数にして実行する
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {fn}
#       machine/ の下の関数の名前
# @within
#   function test:machine/fluid/water
#   function test:machine/process/have_loop
#   function test:machine/process/take_loop

data modify storage test: machine_work.port_queue set from storage test: machine_work.inputs
$data modify storage test: machine_work.port_queue[].fn set value "$(fn)"
function test:machine/port/each_loop
