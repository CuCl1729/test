#> test:machine/port/sort
# 中身を1スロットずつ見る
# @context 機械のマーカー
# @input
#   macro {x, y, z}
#       搬入口の、核からのずれ
# @within function test:machine/port/sort_loop

$execute positioned ~$(x) ~$(y) ~$(z) run function test:machine/port/sort_here
