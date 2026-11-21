#> test:craft/custom/cell_m
# @input
#   macro {i, v}
#       9マスの何番目かと、素材のid
# @within function test:craft/custom/cell

$data modify storage test: craft_work.cells.c$(i) set value "m:$(v)"
