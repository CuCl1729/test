#> test:job/requires_check/research_check_loop
# 内部。job_work.research_queue の研究を1件ずつ見て、済んでいないものがあれば #job_requires_ok を 0 にする
# @context 判定対象のプレイヤー(oh_my_dat はその人を指している)
# @within
#   function test:job/requires_check
#   function test:job/requires_check/research_check_loop
execute unless data storage test: job_work.research_queue[0] run return 0
function test:job/requires_check/research_check_entry with storage test: job_work.research_queue[0]
data remove storage test: job_work.research_queue[0]
return run function test:job/requires_check/research_check_loop
