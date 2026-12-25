#> test:job/requires_check
# 結果を #job_requires_ok test.job.work へ0/1で返す
# (asset.job.jobs[id].requiresの各{job,level}を全て満たしているか)
# @context 判定対象のプレイヤー(呼び出し前にfunction #oh_my_dat:pleaseを@sとして実行済みであること)
# @input
#   macro {id}
#       判定したい職業id
# @within
#   function test:job/ui/list/item
#   function test:job/ui/unlock

scoreboard players set #job_requires_ok test.job.work 1

data remove storage test: job_work.requires_queue
$data modify storage test: job_work.requires_queue set from storage test: asset.job.jobs[{id:"$(id)"}].requires

function test:job/requires_check/loop

# 前提の研究(asset.job.jobs[id].research の各{id})が全部済んでいるか
data remove storage test: job_work.research_queue
$data modify storage test: job_work.research_queue set from storage test: asset.job.jobs[{id:"$(id)"}].research
function test:job/requires_check/research_check_loop

# 競合する職業を解放していれば解放できない(#job_conflict test.job.work を 1 にする)
scoreboard players set #job_conflict test.job.work 0
$data modify storage test: job_work.conflict_queue set from storage test: asset.job.jobs[{id:"$(id)"}].conflicts
function test:job/requires_check/conflict_loop
execute if score #job_conflict test.job.work matches 1 run scoreboard players set #job_requires_ok test.job.work 0
