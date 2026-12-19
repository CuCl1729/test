#> test:ui/hud/sig_gauge
# ゲージの値(今と最大の hi / lo)を hud_work.sig = [0, 今hi, 今lo, 最大hi, 最大lo] に入れる
# @context プレイヤー
# @input
#   macro {stat, max}
#       test.status.<stat> / <max> の名前(大きな数)
# @within function test:ui/hud/check
data modify storage test: hud_work.sig set value [0,0,0,0,0]
$execute store result storage test: hud_work.sig[1] int 1 run scoreboard players get @s test.status.$(stat).hi
$execute store result storage test: hud_work.sig[2] int 1 run scoreboard players get @s test.status.$(stat).lo
$execute store result storage test: hud_work.sig[3] int 1 run scoreboard players get @s test.status.$(max).hi
$execute store result storage test: hud_work.sig[4] int 1 run scoreboard players get @s test.status.$(max).lo
