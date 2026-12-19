#> test:battle/action/flee_face
# 敵の戻り先の方を向かせる(位置は変えない)
# @context 逃げてフィールドに戻ったプレイヤー(その場で)
# @input
#   macro {x, y, z}
#       x, y, z: 敵の戻り先
# @within function test:battle/action/flee_away

$tp @s ~ ~ ~ facing $(x) $(y) $(z)
