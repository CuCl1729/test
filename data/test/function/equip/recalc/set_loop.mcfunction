#> test:equip/recalc/set_loop
# storage test: equip_work.set_queue(シリーズのレジストリのコピー)を1件ずつ見る
# @context プレイヤー
# @within
#   function test:equip/recalc
#   function test:equip/recalc/set_loop

execute unless data storage test: equip_work.set_queue[0] run return 0

data modify storage test: equip_work.set set from storage test: equip_work.set_queue[0]
function test:equip/recalc/set_check with storage test: equip_work.set

data remove storage test: equip_work.set_queue[0]
function test:equip/recalc/set_loop
