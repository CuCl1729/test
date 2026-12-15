#> test:job/ui/acquire
# スキルのボタン。戦闘中は断る。取れればポイントを払って取り(test:job/skill/unlock)、スキルの画面に戻って結果を出す
# @context プレイヤー
# @input
#   macro {job, node}
#       職業id・スキルid
# @within function test:job/ui/tree_item

function #oh_my_dat:please
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run return run function test:job/ui/list
execute if score @s test.battle.id matches 1.. run data modify storage test: ui_work.notice set value {text:"戦闘中はできない",color:"red"}
$execute if score @s test.battle.id matches 1.. run return run function test:job/ui/tree {job:"$(job)"}
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(node):1b} run return run function test:job/ui/tree {job:"$(job)"}

$function test:job/skill/unlock {job:"$(job)",node:"$(node)"}
data modify storage test: ui_work.notice set value {text:"条件が足りない",color:"red"}
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(node):1b} run data modify storage test: ui_work.notice set value {text:"取得した: ",color:"green",extra:[{text:""}]}
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(node):1b} run data modify storage test: ui_work.notice.extra[0].text set from storage test: asset.job.jobs[{id:"$(job)"}].skills[{id:"$(node)"}].label
$return run function test:job/ui/tree {job:"$(job)"}
