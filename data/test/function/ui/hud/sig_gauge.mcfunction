#> test:ui/hud/sig_gauge
# ゲージの値(今と最大の hi / lo)を hud_work.sig = [0, 今hi, 今lo, 最大hi, 最大lo] に入れる。
# 枠(hud_work.frame が空でないとき)があれば、その値の hi / lo を後ろに足す
# @context プレイヤー
# @input
#   macro {stat, max}
#       test.status.<stat> / <max> の名前(大きな数)
# @within function test:ui/hud/check
data modify storage test: hud_work.sig set value [0,0,0,0,0]
execute unless data storage test: hud_work{frame:""} run function test:ui/hud/sig_frame with storage test: hud_work
$execute store result storage test: hud_work.sig[1] int 1 run scoreboard players get @s test.status.$(stat).hi
$execute store result storage test: hud_work.sig[2] int 1 run scoreboard players get @s test.status.$(stat).lo
$execute store result storage test: hud_work.sig[3] int 1 run scoreboard players get @s test.status.$(max).hi
$execute store result storage test: hud_work.sig[4] int 1 run scoreboard players get @s test.status.$(max).lo
