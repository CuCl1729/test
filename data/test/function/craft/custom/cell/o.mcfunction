#> test:craft/custom/cell/o
# @input
#   macro {i, v}
#       9マスの何番目かと、原石の種類
# @within function test:craft/custom/cell

$data modify storage test: craft_work.cells.c$(i) set value "o:$(v)"
