#> test:job/ui/desc
# 職業の説明(シートの「職業」タブの「説明」)があれば、ui_work.lines の末尾に足す
# @context プレイヤー
# @input
#   macro {id}
#       職業id
# @within
#   function test:job/ui/list_item
#   function test:job/ui/list_open

$execute unless data storage test: asset.job.jobs[{id:"$(id)"}].desc run return 0
data modify storage test: ui_work.lines append value {text:""}
$data modify storage test: ui_work.lines[-1].text set from storage test: asset.job.jobs[{id:"$(id)"}].desc
