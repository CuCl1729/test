#> test:craft/custom/cell_v
# @input
#   macro {i, v}
#       9マスの何番目かと、バニラのアイテムのid(minecraft: 付き)
# @within function test:craft/custom/cell

$data modify storage test: craft_work.cells.c$(i) set value "v:$(v)"
