#> test:job/ui/research_line
# 内部。前提の研究1つぶんの行
# @context プレイヤー(oh_my_dat はその人を指している)
# @input
#   macro {id}
#       研究id
# @within function test:job/ui/research_loop
data modify storage test: ui_work.lines append value {text:"研究: ",color:"red",extra:[{text:""}]}
$data modify storage test: ui_work.lines[-1].extra[0].text set from storage test: asset.research.$(id).name
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.research.done.$(id) run data modify storage test: ui_work.lines[-1].color set value "green"
