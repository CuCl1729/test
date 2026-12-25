#> test:equip/recalc/entry_loop
# storage test: equip_work.entry_queue({type,value}の一覧)を先頭から1件ずつ集計値に足す
# @within
#   function test:equip/recalc/add_item
#   function test:equip/recalc/entry_loop
#   function test:equip/recalc/set_check

execute unless data storage test: equip_work.entry_queue[0] run return 0

data modify storage test: equip_work.entry set from storage test: equip_work.entry_queue[0]
function test:equip/recalc/add_entry with storage test: equip_work.entry

data remove storage test: equip_work.entry_queue[0]
function test:equip/recalc/entry_loop
