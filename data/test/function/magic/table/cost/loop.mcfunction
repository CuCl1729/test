#> test:magic/table/cost/loop
# @within
#   function test:magic/table/cost
#   function test:magic/table/cost/loop

execute unless data storage test: magic_table.cq[0] run return 0
data modify storage test: magic_table.ca set value {id:""}
data modify storage test: magic_table.ca.id set from storage test: magic_table.cq[0]
data remove storage test: magic_table.cq[0]
function test:magic/table/cost/one with storage test: magic_table.ca
function test:magic/table/cost/loop
