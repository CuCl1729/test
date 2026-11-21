#> test:machine/port/out/push_into
# @context 機械のマーカー
# @input
#   macro {tx, ty, tz}
#       送り先の、核からのずれ(ほかのキーも渡ってくるが使わない)
# @within function test:machine/port/out/push_item_loop

$execute at @s positioned ~$(tx) ~$(ty) ~$(tz) run function test:machine/port/out/push_insert_loop
