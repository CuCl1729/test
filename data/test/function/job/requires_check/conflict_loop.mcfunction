#> test:job/requires_check/conflict_loop
# job_work.conflict_queue(競合する職業idの一覧)を末尾から見て、1つでも解放済みなら #job_conflict test.job.work を 1 にする
# @context プレイヤー(oh_my_dat はその人を指している)
# @within
#   function test:job/requires_check
#   function test:job/requires_check/conflict_loop
execute unless data storage test: job_work.conflict_queue[-1] run return 0
data modify storage test: job_work.conflict_entry set value {id:""}
data modify storage test: job_work.conflict_entry.id set from storage test: job_work.conflict_queue[-1]
data remove storage test: job_work.conflict_queue[-1]
function test:job/requires_check/conflict_entry with storage test: job_work.conflict_entry
function test:job/requires_check/conflict_loop
