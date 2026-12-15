#> test:job/ui/req_loop
# job_work.req_q(前提の職業 {job, level} のコピー)を先頭から1行ずつ ui_work.lines へ足す
# @context プレイヤー(please実行済み)
# @within
#   function test:job/ui/list_item
#   function test:job/ui/req_loop

execute unless data storage test: job_work.req_q[0] run return 0
function test:job/ui/req_line with storage test: job_work.req_q[0]
data remove storage test: job_work.req_q[0]
function test:job/ui/req_loop
