#> test:job/ui/tree/loop
# job_work.ui_q(スキルの定義のコピー)を先頭から1つずつ job_work.skill_entry(職業idつき)にしてボタンにする
# @context プレイヤー(please実行済み)
# @within
#   function test:job/ui/tree/head
#   function test:job/ui/tree/loop

execute unless data storage test: job_work.ui_q[0] run return 0
data modify storage test: job_work.skill_entry set from storage test: job_work.ui_q[0]
data remove storage test: job_work.ui_q[0]
data modify storage test: job_work.skill_entry.job set from storage test: job_work.ui_t.job
function test:job/ui/tree/item with storage test: job_work.skill_entry
function test:job/ui/tree/loop
