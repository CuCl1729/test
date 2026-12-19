#> test:ui/hud/sig_number
# 数字の値を hud_work.sig = [0, 値] に入れる
# @context プレイヤー
# @input
#   macro {stat, max}
#       test.status.<stat> の名前(32bit の数。max は使わない)
# @within function test:ui/hud/check
data modify storage test: hud_work.sig set value [0,0]
$execute store result storage test: hud_work.sig[1] int 1 run scoreboard players get @s test.status.$(stat)
