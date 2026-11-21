#> test:machine/port/out/place_into
# machine_work.stack を、入らなくなるまで1個ずつ、その搬出口の中に入れる
# @context 機械のマーカー
# @input
#   macro {x, y, z}
#       搬出口の、核からのずれ(ほかのキーも渡ってくるが使わない)
# @within function test:machine/port/out/place_try_loop

$execute at @s positioned ~$(x) ~$(y) ~$(z) run function test:machine/port/out/place_loop
