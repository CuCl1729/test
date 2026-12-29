#> test:machine/port/each_at
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {x, y, z, fn}
#       搬入口の、核からのずれと、そこで実行する関数
# @within function test:machine/port/each_loop

$execute positioned ~$(x) ~$(y) ~$(z) run function test:machine/$(fn) with storage test: machine_work.port_arg
