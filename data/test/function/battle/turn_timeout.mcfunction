#> test:battle/turn_timeout
# 30秒以内に行動しなかったので、行動UIを片付けて防御させる(防御がturn_endまで進める)
# @context 手番のプレイヤー(at @s)
# @within function test:battle/turn_timer_tick

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は時間切れのため防御した",color:gray}]

function test:battle/ui/cleanup
function test:battle/action/defend
