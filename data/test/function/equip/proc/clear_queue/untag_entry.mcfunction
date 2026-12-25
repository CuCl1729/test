#> test:equip/proc/clear_queue/untag_entry
# 予約のタグ equip_proc.<id> を外す
# @input
#   macro {id}
#       イベント
# @within function test:equip/proc/clear_queue/untag_loop

$tag @s remove equip_proc.$(id)
