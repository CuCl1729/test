#> test:magic/dash/land
# 渡せないため先にstorageへコピーしたもの)。向きは ~ ~ にして、代理のyaw0でカメラを変えない。
# @context 持ち主
# @input
#   macro {x, y, z}
#       magic/dash/tick が、マクロはNBTパスの値しか
# @within function test:magic/dash/tick
$execute positioned 0.0 0.0 0.0 run teleport @s ~$(x) ~$(y) ~$(z) ~ ~
