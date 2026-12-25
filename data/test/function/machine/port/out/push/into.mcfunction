#> test:machine/port/out/push/into
# @context 機械のマーカー
# @input
#   macro {tx, ty, tz}
#       送り先の、核からのずれ(ほかのキーも渡ってくるが使わない)
# @within function test:machine/port/out/push/item_loop

$execute at @s positioned ~$(tx) ~$(ty) ~$(tz) run function test:machine/port/out/push/insert_loop
