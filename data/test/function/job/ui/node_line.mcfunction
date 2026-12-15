#> test:job/ui/node_line
# 前提のスキル1つの行「前提: <名前>」。取っていれば緑、まだなら赤
# @context プレイヤー(please実行済み)
# @input
#   macro {job, id}
#       職業id・前提のスキルid
# @within function test:job/ui/node_loop

data modify storage test: ui_work.lines append value {text:"前提: ",color:"red",extra:[{text:""}]}
$data modify storage test: ui_work.lines[-1].extra[0].text set from storage test: asset.job.jobs[{id:"$(job)"}].skills[{id:"$(id)"}].label
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(id):1b} run data modify storage test: ui_work.lines[-1].color set value "green"
