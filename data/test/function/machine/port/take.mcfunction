#> test:machine/port/take
# machine_work.take のスロットから1個取り出し、
# 処理が終わるまでマーカーのデータ(data.machine.processing)に持っておく
# @context 機械のマーカー
# @input
#   macro {x, y, z}
#       原石の入っている搬入口(machine_work.ore_port)
# @within function test:machine/run/start

data modify entity @s data.machine.processing set from storage test: machine_work.take
data remove entity @s data.machine.processing.Slot
data modify entity @s data.machine.processing.count set value 1
$execute positioned ~$(x) ~$(y) ~$(z) run function test:machine/port/take_slot with storage test: machine_work.take
