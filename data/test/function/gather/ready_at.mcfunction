#> test:gather/ready_at
# 復活の時刻を #gather_ready に入れる(無ければ0のまま)
# @input
#   macro {point, dim}
#       ポイントとマップ(ほかのキーも渡ってくるが使わない)
# @within function test:gather/take

$execute store result score #gather_ready test.temporary run data get storage test: gather_state.$(dim).$(point).ready_at
