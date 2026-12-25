#> test:magic/table/line/pad
# n ドットの空白を magic_table.line に足す
# @input
#   macro {n}
#       ドット(1〜64)
# @within function test:magic/table/line/pad_x

$data modify storage test: magic_table.line.extra append from storage test: asset.magic.pad[$(n)]
