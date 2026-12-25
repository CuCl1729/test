#> test:job/ui/ask/open
# 職業の確かめる画面を出してよければ、取ったスキルの名前を job_work.reset_names に並べて1を返す。
# 未解放なら一覧、戦闘中なら理由を付けてスキルの画面を出して0を返す
# @context プレイヤー
# @input
#   macro {job}
#       職業id
# @within
#   function test:job/ui/abandon_ask
#   function test:job/ui/reset_ask
function #oh_my_dat:please
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run function test:job/ui/list
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run return 0
execute if score @s test.battle.id matches 1.. run data modify storage test: ui_work.notice set value {text:"戦闘中はできない",color:"red"}
$execute if score @s test.battle.id matches 1.. run function test:job/ui/tree {job:"$(job)"}
execute if score @s test.battle.id matches 1.. run return 0
data modify storage test: job_work.reset_names set value []
$data modify storage test: job_work.reset_queue set from storage test: asset.job.jobs[{id:"$(job)"}].skills
$function test:job/reset/names_loop {job:"$(job)"}
execute unless data storage test: job_work.reset_names[0] run data modify storage test: job_work.reset_names append value "なし"
return 1
