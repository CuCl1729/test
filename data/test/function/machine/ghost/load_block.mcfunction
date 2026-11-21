#> test:machine/ghost/load_block
# そのブロックを machine_work.ghost_arg.block に入れる
# @input
#   macro {ghost_casing}
#       ゴーストに見せる筐体の種類(machine_work。ほかのキーも渡ってくるが使わない)
# @within function test:machine/ghost/update

$data modify storage test: machine_work.ghost_arg.block set from storage test: asset.casing.$(ghost_casing).block
