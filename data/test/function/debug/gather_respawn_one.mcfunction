#> test:debug/gather_respawn_one
# @input
#   macro {point, dim}
#       ポイントとマップ(ほかのキーも渡ってくるが使わない)
# @within function test:debug/gather_respawn

$data modify storage test: gather_state.$(dim).$(point).ready_at set value 0
