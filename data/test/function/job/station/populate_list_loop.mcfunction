#> test:job/station/populate_list_loop
# registry_work.job_queueを末尾から、スロット1〜7に詰める
# @context Jobステーション本体(please実行済み)
# @within
#   function test:job/station/populate_list
#   function test:job/station/populate_list_loop

execute unless data storage test: registry_work.job_queue[-1] run return 0
execute if score #job_slot test.temporary matches 8.. run return 0

data modify storage test: registry_work.job_entry set from storage test: registry_work.job_queue[-1]
data remove storage test: registry_work.job_queue[-1]

execute store result storage test: registry_work.job_entry.slot int 1 run scoreboard players get #job_slot test.temporary
function test:job/station/populate_list_slot with storage test: registry_work.job_entry

scoreboard players add #job_slot test.temporary 1
function test:job/station/populate_list_loop
