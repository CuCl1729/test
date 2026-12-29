#> test:magic/table/cost/line_loop
# @within
#   function test:magic/table/cost/line
#   function test:magic/table/cost/line_loop

execute unless data storage test: ui_work.lines[0] run return 0
data modify storage test: ui_work.dlg.body[-1].contents.extra append value {text:"  "}
data modify storage test: ui_work.dlg.body[-1].contents.extra append from storage test: ui_work.lines[0]
data remove storage test: ui_work.lines[0]
function test:magic/table/cost/line_loop
