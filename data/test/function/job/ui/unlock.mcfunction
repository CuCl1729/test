#> test:job/ui/unlock
# 未解放の職業のボタン。戦闘中・条件が足りないときは一覧に戻って理由を出す。解放したらその職業のスキルの画面へ
# @context プレイヤー
# @input
#   macro {id}
#       職業id
# @within function test:job/ui/list_item

function #oh_my_dat:please
execute if score @s test.battle.id matches 1.. run data modify storage test: ui_work.notice set value {text:"戦闘中はできない",color:"red"}
execute if score @s test.battle.id matches 1.. run return run function test:job/ui/list
$function test:job/requires_check {id:"$(id)"}
execute if score #job_requires_ok test.job.work matches 0 run data modify storage test: ui_work.notice set value {text:"条件が足りない",color:"red"}
execute if score #job_conflict test.job.work matches 1 run data modify storage test: ui_work.notice set value {text:"競合する職業がある",color:"red"}
execute if score #job_requires_ok test.job.work matches 0 run return run function test:job/ui/list

$function test:job/unlock {id:"$(id)"}
data modify storage test: ui_work.notice set value {text:"解放した",color:"green"}
$return run function test:job/ui/tree {job:"$(id)"}
