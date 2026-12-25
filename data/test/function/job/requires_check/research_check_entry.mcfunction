#> test:job/requires_check/research_check_entry
# 内部。研究 id が済んでいなければ #job_requires_ok を 0 にする
# @context 判定対象のプレイヤー(oh_my_dat はその人を指している)
# @input
#   macro {id}
#       研究id
# @within function test:job/requires_check/research_check_loop
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.research.done.$(id) run scoreboard players set #job_requires_ok test.job.work 0
