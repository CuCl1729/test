#> test:job/abandon/run
# 職業を手放す。その職業のレベル・経験値・スキル・スキルポイントを消して未解放に戻す(あとでまた解放できる)。
# 戦闘中(#abandon_why 1)、解放済みのほかの職業の前提になっている(#abandon_why 2、相手の名前は job_work.abandon_by)ときは何もせず fail
# @context プレイヤー(oh_my_dat はその人を指している)
# @input
#   macro {job}
#       手放す職業
# @within function test:job/ui/abandon_do
scoreboard players set #abandon_why test.temporary 1
execute if score @s test.battle.id matches 1.. run return fail
scoreboard players set #abandon_why test.temporary 0
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run return fail

data remove storage test: job_work.abandon_by
data modify storage test: job_work.abandon_q set value []
$data modify storage test: job_work.abandon_q append from storage test: asset.job.jobs[{requires:[{job:"$(job)"}]}]
function test:job/abandon/needed_loop
scoreboard players set #abandon_why test.temporary 2
execute if data storage test: job_work.abandon_by run return fail
scoreboard players set #abandon_why test.temporary 0

$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job)
$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job)
$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.skill_order[{job:"$(job)"}]
function test:job/refresh_bonus
function test:job/bundle/rebuild
function test:job/advancement/sync
return 1
