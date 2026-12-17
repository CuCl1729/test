#> test:job/skill/load_entry
# レジストリから該当スキル1件をjob_work.skill_entryへ読み込み、
# 呼び出し元が使い回せるよう.jobフィールド(職業id)も足しておく
# @input
#   macro {job, node}
#       職業id・ノードid
# @within
#   function test:battle/action/job_skill_cast
#   function test:battle/action/skill_list/add_job
#   function test:job/bundle/build_entry
#   function test:job/skill/party/battle_resolve
#   function test:job/skill/unlock
#   function test:job/skill/use

$data modify storage test: job_work.skill_entry set from storage test: asset.job.jobs[{id:"$(job)"}].skills[{id:"$(node)"}]
$data modify storage test: job_work.skill_entry.job set value "$(job)"
