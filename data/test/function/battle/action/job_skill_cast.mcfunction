#> test:battle/action/job_skill_cast
# レジストリからkind/paramsを引いて
# 対応するターン制ハンドラ(test:battle/action/job_skill/handler/<kind>)へparamsを渡して呼ぶ
# @context 詠唱者(手番)
# @input
#   macro {job, node}
#       選ばれた職業スキル参照
# @within function test:battle/action/skill_list/dispatch

execute unless function test:battle/ui/current_actor run return 0
function #oh_my_dat:please
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(node):1b} run return 0
$execute store result score #job_active test.job.work run function test:job/skill/is_battle_active {job:"$(job)",node:"$(node)"}
execute if score #job_active test.job.work matches 0 run return run function test:battle/action/passive_refused
$function test:job/skill/load_entry {job:"$(job)",node:"$(node)"}

# クールダウン中は手番を使わずに選び直しへ(「あとNターン」は check が出す)
execute unless function test:job/skill/cd/check run return run function test:battle/action/mp_short
function test:battle/action/job_skill_dispatch with storage test: job_work.skill_entry
