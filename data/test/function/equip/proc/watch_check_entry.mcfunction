#> test:equip/proc/watch_check_entry
# その枠を持っている(タグ equip_watch.<id>)ときだけ比べる
# @input
#   macro {id}
#       しきい値型のイベント
# @within function test:equip/proc/watch_check_loop

$execute if entity @s[tag=equip_watch.$(id)] run function test:equip/proc/watch_below with storage test: equip_work.watch_cur
