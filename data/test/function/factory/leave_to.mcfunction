#> test:factory/leave_to
# そこへ戻す
# @context プレイヤー
# @input
#   macro {dim, x, y, z, yaw, pitch}
#       工場へ行く前の場所と向き
# @within function test:factory/leave

$execute in $(dim) run tp @s $(x) $(y) $(z) $(yaw) $(pitch)
return 1
