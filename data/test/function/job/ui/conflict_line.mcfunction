#> test:job/ui/conflict_line
# @context プレイヤー
# @input
#   macro {id}
#       競合する職業
# @within function test:job/ui/conflict_loop
data modify storage test: ui_work.lines append value {text:"競合: ",color:"gray",extra:[{text:""}]}
$data modify storage test: ui_work.lines[-1].extra[0].text set from storage test: asset.job.jobs[{id:"$(id)"}].label
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(id) run data modify storage test: ui_work.lines[-1].color set value "red"
