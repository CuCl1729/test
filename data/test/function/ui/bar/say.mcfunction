#> test:ui/bar/say
# アクションバーに msg を 50tick 出す(HUD は消さない)。アクションバーのメッセージはすべてこれで出す。
# スコアや storage の部品は、呼んだ時点の値で文字に固める(毎tick出し直すので、後で値が変わってもメッセージは変わらない)。
# 呼んだ側の oh_my_dat の指し先は変えない(メッセージは storage test: bar_msg.p<test.pid> に置く)
# @context メッセージを見せるプレイヤー
# @input
#   macro {msg}
#       出すテキスト(テキストの部品か、そのリスト)
# @public
$data modify storage test: bar_work.msg set value $(msg)
execute in minecraft:overworld run item replace block 0 -64 0 container.26 with minecraft:paper
execute in minecraft:overworld run item modify block 0 -64 0 container.26 test:ui/bar_resolve
execute store result storage test: bar_work.me.pid int 1 run scoreboard players get @s test.pid
function test:ui/bar/keep with storage test: bar_work.me
execute in minecraft:overworld run item replace block 0 -64 0 container.26 with minecraft:air
scoreboard players set @s test.ui.bar_hold 50
return 1
