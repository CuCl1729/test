#> test:battle/slot/tp_at
# 整数の座標なので、x と z はブロックの中央になる
# @context 参加者
# @input
#   macro {x, y, z, yaw}
# @within function test:battle/slot/tp

$execute in test:arena run teleport @s $(x) $(y) $(z) $(yaw) 0
