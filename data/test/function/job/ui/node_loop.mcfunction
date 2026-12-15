#> test:job/ui/node_loop
# job_work.ui_nq(前提のスキルidのコピー)を先頭から1行ずつ ui_work.lines へ足す
# @context プレイヤー(please実行済み)
# @within
#   function test:job/ui/node_loop
#   function test:job/ui/tree_need

execute unless data storage test: job_work.ui_nq[0] run return 0
data modify storage test: job_work.ui_n set value {job:"",id:""}
data modify storage test: job_work.ui_n.job set from storage test: job_work.skill_entry.job
data modify storage test: job_work.ui_n.id set from storage test: job_work.ui_nq[0]
data remove storage test: job_work.ui_nq[0]
function test:job/ui/node_line with storage test: job_work.ui_n
function test:job/ui/node_loop
