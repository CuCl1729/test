#> test:job/ui/tree_item
# スキル1つのボタン。取得済みは「<名前> [済]」(緑)、取れるものは黄色、足りないものは灰色。
# ポインタを重ねると説明(シートの「説明」)、パッシブの効果と、まだなら条件(レベル・ポイント・前提。満たせば緑、足りなければ赤)が出る
# @context プレイヤー(please実行済み)
# @input
#   macro {job, id, label}
#       スキルの定義(job_work.skill_entry)
# @within function test:job/ui/tree_loop

scoreboard players set #node_state test.temporary 2
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(id):1b} run function test:job/skill/eligibility_check with storage test: job_work.skill_entry
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(id):1b} run scoreboard players operation #node_state test.temporary = #job_skill_ok test.job.work

$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/acquire {job:\"$(job)\",node:\"$(id)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(label)",color:"gray"}
$execute if score #node_state test.temporary matches 2 run data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(label) [済]",color:"green"}
execute if score #node_state test.temporary matches 1 run data modify storage test: ui_work.dlg.actions[-1].label.color set value "yellow"

data modify storage test: ui_work.lines set value []
execute if data storage test: job_work.skill_entry.lore run data modify storage test: ui_work.lines set from storage test: job_work.skill_entry.lore
execute if data storage test: job_work.skill_entry.desc run data modify storage test: ui_work.lines prepend value {text:""}
execute if data storage test: job_work.skill_entry.desc run data modify storage test: ui_work.lines[0].text set from storage test: job_work.skill_entry.desc
execute unless score #node_state test.temporary matches 2 run function test:job/ui/tree_need with storage test: job_work.skill_entry
function test:ui/dialog/lines
execute if data storage test: ui_work.joined.extra[0] run data modify storage test: ui_work.dlg.actions[-1].tooltip set from storage test: ui_work.joined
