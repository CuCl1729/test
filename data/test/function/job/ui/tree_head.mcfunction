#> test:job/ui/tree_head
# スキルの画面を組んで出す。スキルごとのボタン、「スキルをリセット」、「職業を手放す」、戻る(一覧)
# @context プレイヤー(please実行済み)
# @input
#   macro {job, label, lv, sp}
#       職業idと名前、その人のレベル・スキルポイント
# @within function test:job/ui/tree

$function test:ui/dialog/begin {title:"$(label) Lv.$(lv)"}
$data modify storage test: ui_work.dlg.body set value [{type:"minecraft:plain_message",contents:"スキルポイント $(sp)"}]
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body prepend value {type:"minecraft:plain_message",contents:""}
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body[0].contents set from storage test: ui_work.notice
data remove storage test: ui_work.notice

$data modify storage test: job_work.ui_q set from storage test: asset.job.jobs[{id:"$(job)"}].skills
function test:job/ui/tree_loop
$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/reset_ask {job:\"$(job)\"}"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"スキルをリセット",color:"red"}
$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/abandon_ask {job:\"$(job)\"}"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"職業を手放す",color:"dark_red"}
data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:job/ui/list"}
return run function test:ui/dialog/show
