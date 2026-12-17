#> test:job/ui/conflict_loop
# job_work.req_q(競合する職業idの一覧)を先頭から1行ずつ「競合: <名前>」として ui_work.lines へ足す。解放済みの相手は赤
# @context プレイヤー
# @within
#   function test:job/ui/conflict_loop
#   function test:job/ui/list_item
execute unless data storage test: job_work.req_q[0] run return 0
data modify storage test: job_work.conflict_entry set value {id:""}
data modify storage test: job_work.conflict_entry.id set from storage test: job_work.req_q[0]
function test:job/ui/conflict_line with storage test: job_work.conflict_entry
data remove storage test: job_work.req_q[0]
function test:job/ui/conflict_loop
