#> test:machine/port/find
# 中身から原石を探す
# @context 機械のマーカー
# @input
#   macro {x, y, z}
#       搬入口の、核からのずれ
# @within function test:machine/port/find_loop

$execute positioned ~$(x) ~$(y) ~$(z) run function test:machine/port/find_here
