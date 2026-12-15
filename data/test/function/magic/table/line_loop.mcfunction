#> test:magic/table/line_loop
# magic_table.q の先頭の要素を magic_table.line に足す(アイコンと名前。前に空白、つなぎは前後に →)。
# #mt_sep test.temporary が1なら前に空白が要る(行の頭と → の直後は要らない)
# @within
#   function test:magic/table/line
#   function test:magic/table/line_loop

execute unless data storage test: magic_table.q[0] run return 0
data modify storage test: magic_table.lab_q set value {id:""}
data modify storage test: magic_table.lab_q.id set from storage test: magic_table.q[0]
data remove storage test: magic_table.q[0]
function test:magic/table/label with storage test: magic_table.lab_q
execute if data storage test: magic_table.lab{kind:"link"} run data modify storage test: magic_table.line.extra append value {text:" → ",color:"gray"}
execute unless data storage test: magic_table.lab{kind:"link"} if score #mt_sep test.temporary matches 1 run data modify storage test: magic_table.line.extra append value {text:" "}
data modify storage test: magic_table.line.extra append value {text:"",color:"gray"}
data modify storage test: magic_table.line.extra[-1].text set from storage test: magic_table.lab.icon
data modify storage test: magic_table.line.extra[-1].color set from storage test: magic_table.lab.color
data modify storage test: magic_table.line.extra append value {text:"",color:"gray"}
data modify storage test: magic_table.line.extra[-1].text set from storage test: magic_table.lab.label
data modify storage test: magic_table.line.extra[-1].color set from storage test: magic_table.lab.color
scoreboard players set #mt_sep test.temporary 1
execute if data storage test: magic_table.lab{kind:"link"} run data modify storage test: magic_table.line.extra append value {text:" → ",color:"gray"}
execute if data storage test: magic_table.lab{kind:"link"} run scoreboard players set #mt_sep test.temporary 0
function test:magic/table/line_loop
