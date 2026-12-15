#> test:magic/table/line_loop
# magic_table.q の先頭から1つずつ、名前を要素の色で magic_table.line に足す
# @context プレイヤー
# @within
#   function test:magic/table/line
#   function test:magic/table/line_loop

execute unless data storage test: magic_table.q[0] run return 0
execute if data storage test: magic_table.line.extra[0] run data modify storage test: magic_table.line.extra append value {text:"、",color:"gray"}
data modify storage test: magic_table.lab_q set value {id:""}
data modify storage test: magic_table.lab_q.id set from storage test: magic_table.q[0]
data remove storage test: magic_table.q[0]
function test:magic/table/label with storage test: magic_table.lab_q
data modify storage test: magic_table.line.extra append value {text:"",color:"gray"}
data modify storage test: magic_table.line.extra[-1].text set from storage test: magic_table.lab.label
data modify storage test: magic_table.line.extra[-1].color set from storage test: magic_table.lab.color
function test:magic/table/line_loop
