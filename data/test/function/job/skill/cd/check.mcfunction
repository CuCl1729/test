#> test:job/skill/cd/check
# 職業スキル(job_work.skill_entry)のクールダウン中なら「あとN秒」(ターン制では「あとNターン」)と出して 0、使えるなら 1
# @context 使うプレイヤー
# @within
#   function test:battle/action/job_skill_cast
#   function test:job/skill/use
execute unless data storage test: job_work.skill_entry.params.cooldown_sec run return 1
function #oh_my_dat:please
return run function test:job/skill/cd/check_at with storage test: job_work.skill_entry
