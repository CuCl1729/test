#> test:magic/homing/steer_apply
# @context 狙う側
# @input
#   macro {yaw, pitch}
#       上限で切った後の向き
# @within function test:magic/homing/steer
$teleport @s ~ ~ ~ $(yaw) $(pitch)
