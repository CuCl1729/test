#> test:battle/action/skill_list/add_jobs
# skill_list.jobs(skill_order)を新しい順([-1] から)に見て、戦闘で使える職業スキルを {kind:"job", job, node, label} で積む
# @within
#   function test:battle/action/skill_list/add_jobs
#   function test:battle/action/skill_list/build
execute unless data storage test: skill_list.jobs[-1] run return 0
data modify storage test: skill_list.je set from storage test: skill_list.jobs[-1]
data remove storage test: skill_list.jobs[-1]
execute store result score #job_active test.job.work run function test:job/skill/is_battle_active with storage test: skill_list.je
execute if score #job_active test.job.work matches 1 run function test:battle/action/skill_list/add_job with storage test: skill_list.je
function test:battle/action/skill_list/add_jobs
