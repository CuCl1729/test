#> test:ui/hud/sig_frame
# 内部。枠の値(test.status.<frame> の hi / lo)を hud_work.sig の後ろに足す
# @context プレイヤー
# @input
#   macro {frame}
#       枠に出す値の名前(大きな数)
# @within function test:ui/hud/sig_gauge
data modify storage test: hud_work.sig append value 0
data modify storage test: hud_work.sig append value 0
$execute store result storage test: hud_work.sig[5] int 1 run scoreboard players get @s test.status.$(frame).hi
$execute store result storage test: hud_work.sig[6] int 1 run scoreboard players get @s test.status.$(frame).lo
