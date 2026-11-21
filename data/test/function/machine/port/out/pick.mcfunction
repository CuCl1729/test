#> test:machine/port/out/pick
# machine_work.outputs[i] を machine_work.out_pos にする
# @input
#   macro {i}
#       使う搬出口の番号
# @within function test:machine/port/out/place_try_loop

$data modify storage test: machine_work.out_pos set from storage test: machine_work.outputs[$(i)]
