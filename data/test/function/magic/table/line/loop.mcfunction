#> test:magic/table/line/loop
# magic_table.q の先頭の要素を段(magic_table.st の最後)に足す。つなぎなら段を閉じて次の段を始める
# @within
#   function test:magic/table/line/list
#   function test:magic/table/line/loop

execute unless data storage test: magic_table.q[0] run return 0
data modify storage test: magic_table.lab_q set value {id:""}
data modify storage test: magic_table.lab_q.id set from storage test: magic_table.q[0]
data remove storage test: magic_table.q[0]
function test:magic/table/label with storage test: magic_table.lab_q
execute if data storage test: magic_table.lab{kind:"link"} run function test:magic/table/line/stage_link with storage test: magic_table.lab_q
execute unless data storage test: magic_table.lab{kind:"link"} run function test:magic/table/line/stage_add with storage test: magic_table.lab_q
function test:magic/table/line/loop
