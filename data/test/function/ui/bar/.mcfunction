#> test:ui/bar/
# 毎tick、アクションバーに HUD(test:ui/hud/)と、test:ui/bar/say で出したメッセージ(50tick)を出す
# @context プレイヤー
# @within function test:tick
function oh_my_dat:please
function test:ui/hud/
execute if score @s test.ui.bar_hold matches 1.. run scoreboard players remove @s test.ui.bar_hold 1
execute store result storage test: bar_work.me.pid int 1 run scoreboard players get @s test.pid
execute if score @s test.ui.bar_hold matches 1.. run return run function test:ui/bar/show with storage test: bar_work.me
title @s actionbar [{text:""},{storage:"oh_my_dat:",nbt:"_[-4][-4][-4][-4][-4][-4][-4][-4].test.hud.line",interpret:true}]
