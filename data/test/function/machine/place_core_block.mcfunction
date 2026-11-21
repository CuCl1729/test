#> test:machine/place_core_block
# 実行位置に置く
# @input
#   macro {core}
#       核のブロック(ほかのキーも渡ってくるが使わない)
# @within function test:machine/place_core

$setblock ~ ~ ~ $(core)
