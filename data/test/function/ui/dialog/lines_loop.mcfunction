#> test:ui/dialog/lines_loop
# 残りの行を、前に改行を入れて ui_work.joined に足す
# @within
#   function test:ui/dialog/lines
#   function test:ui/dialog/lines_loop

execute unless data storage test: ui_work.lines[0] run return 0
data modify storage test: ui_work.joined.extra append value {text:"\n"}
data modify storage test: ui_work.joined.extra append from storage test: ui_work.lines[0]
data remove storage test: ui_work.lines[0]
function test:ui/dialog/lines_loop
