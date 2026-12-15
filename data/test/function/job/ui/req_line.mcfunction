#> test:job/ui/req_line
# 前提の職業1つの行「<名前> Lv.N」。足りていれば緑、足りなければ赤
# @context プレイヤー(please実行済み)
# @input
#   macro {job, level}
#       前提の職業とレベル
# @within function test:job/ui/req_loop

$data modify storage test: ui_work.lines append value {text:"",color:"red",extra:[{text:""},{text:" Lv.$(level)"}]}
$data modify storage test: ui_work.lines[-1].extra[0].text set from storage test: asset.job.jobs[{id:"$(job)"}].label
scoreboard players set #have test.job.work 0
$execute store result score #have test.job.work run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).level
$execute if score #have test.job.work matches $(level).. run data modify storage test: ui_work.lines[-1].color set value "green"
