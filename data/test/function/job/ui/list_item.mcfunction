#> test:job/ui/list_item
# 職業1つのボタン。解放済みなら test:job/ui/list_open、まだなら解放のボタン(条件をポインタで出す)
# @context プレイヤー(please実行済み)
# @input
#   macro {id, label}
#       職業の定義(job_work.ui_e)
# @within function test:job/ui/list_loop

$execute store result storage test: job_work.ui_e.lv int 1 run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(id).level
$execute store result storage test: job_work.ui_e.sp int 1 run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(id).skill_point
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(id) run return run function test:job/ui/list_open with storage test: job_work.ui_e

$function test:job/requires_check {id:"$(id)"}
$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/unlock {id:\"$(id)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(label)(未解放)",color:"gray"}
execute if score #job_requires_ok test.job.work matches 1 run data modify storage test: ui_work.dlg.actions[-1].label.color set value "yellow"

data modify storage test: ui_work.lines set value []
function test:job/ui/desc with storage test: job_work.ui_e
data modify storage test: job_work.req_q set from storage test: job_work.ui_e.requires
function test:job/ui/req_loop
data modify storage test: job_work.req_q set from storage test: job_work.ui_e.research
function test:job/ui/research_loop
data modify storage test: job_work.req_q set from storage test: job_work.ui_e.conflicts
function test:job/ui/conflict_loop
function test:ui/dialog/lines
execute if data storage test: ui_work.joined.extra[0] run data modify storage test: ui_work.dlg.actions[-1].tooltip set from storage test: ui_work.joined
