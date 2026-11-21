#> test:factory/leave_default
# @context プレイヤー
# @input
#   macro {factory_return_x}
#       戻る場所が記録されていないときの test:action の座標(asset.config。ほかのキーも渡ってくるが使わない)
#   macro {factory_return_y, factory_return_z}
# @within function test:factory/leave

$execute in test:action run tp @s $(factory_return_x) $(factory_return_y) $(factory_return_z)
