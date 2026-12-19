#> test:job/ui/research_loop
# 内部。job_work.req_q の研究ごとに「研究: <名前>」の行を足す(済みは緑、まだは赤)
# @context プレイヤー(oh_my_dat はその人を指している)
# @within
#   function test:job/ui/list_item
#   function test:job/ui/research_loop
execute unless data storage test: job_work.req_q[0] run return 0
function test:job/ui/research_line with storage test: job_work.req_q[0]
data remove storage test: job_work.req_q[0]
return run function test:job/ui/research_loop
