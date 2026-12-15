#> test:job/ui/tree_need
# まだ取っていないスキルの条件の行を ui_work.lines へ足す。直前の test:job/skill/eligibility_check の値を使う
# @context プレイヤー(please実行済み)
# @input
#   macro {requires_level, cost}
#       スキルの定義(job_work.skill_entry)
# @within function test:job/ui/tree_item

$data modify storage test: ui_work.lines append value {text:"Lv.$(requires_level)",color:"red"}
execute if score #have_level test.job.work >= #need_level test.job.work run data modify storage test: ui_work.lines[-1].color set value "green"
$data modify storage test: ui_work.lines append value {text:"ポイント $(cost)",color:"red"}
execute if score #have_point test.job.work >= #need_point test.job.work run data modify storage test: ui_work.lines[-1].color set value "green"
data modify storage test: job_work.ui_nq set from storage test: job_work.skill_entry.requires_nodes
function test:job/ui/node_loop
