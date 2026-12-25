#> test:equip/proc/watch/check
# HPなどはダメージ以外(毒など)でも減るので、ダメージ処理の中ではなくtickで毎回比べる
# @context しきい値型のイベントの枠を持つプレイヤー(test.equip.has_watch=1。test:tickから、at @s)
# @within
#   function test:battle/turn/proc_all
#   function test:tick

data modify storage test: equip_work.watch_queue set from storage test: asset.equip.proc_events
function test:equip/proc/watch/check_loop
