#> test:magic/beam/radial_one
# 水平(pitch 0)に出す
# @input
#   macro {yaw}
#       このビームの水平の向き(ほかのキーも渡ってくるが使わない)
# @within function test:magic/beam/radial_loop
$execute rotated $(yaw) 0 run function test:magic/beam/spawn
