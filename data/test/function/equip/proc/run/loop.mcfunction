#> test:equip/proc/run/loop
# equip_work.proc_queue を先頭から1件ずつ test:equip/proc/run/entry へ渡す
# @within
#   function test:equip/proc/run/all
#   function test:equip/proc/run/loop

execute unless data storage test: equip_work.proc_queue[0] run return 0

function test:equip/proc/run/entry with storage test: equip_work.proc_queue[0]

data remove storage test: equip_work.proc_queue[0]
function test:equip/proc/run/loop
