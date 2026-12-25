#> test:equip/event/loop
# 一覧を先頭から見て、eventが一致する効果だけを振り分ける
# @input
#   macro {event}
#       処理中のイベント
# @within
#   function test:equip/event
#   function test:equip/event/loop

$execute unless data storage test: equip_work.event_queue.$(event)[0] run return 0

$data modify storage test: equip_work.current set from storage test: equip_work.event_queue.$(event)[0]
$data remove storage test: equip_work.event_queue.$(event)[0]

$execute if data storage test: equip_work.current{event:"$(event)"} run function test:equip/event/effect_dispatch with storage test: equip_work.current

$function test:equip/event/loop {event:"$(event)"}
