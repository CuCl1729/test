#> test:job/ui/list_loop
# job_work.ui_q(職業の定義のコピー)を先頭から1つずつボタンにする
# @context プレイヤー(please実行済み)
# @within
#   function test:job/ui/list
#   function test:job/ui/list_loop

execute unless data storage test: job_work.ui_q[0] run return 0
data modify storage test: job_work.ui_e set from storage test: job_work.ui_q[0]
data remove storage test: job_work.ui_q[0]
function test:job/ui/list_item with storage test: job_work.ui_e
function test:job/ui/list_loop
