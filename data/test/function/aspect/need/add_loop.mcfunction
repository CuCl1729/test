#> test:aspect/need/add_loop
# storage test: aspect_work.q([{id, n}])を、要る相(#asp_need test.aspect.<id>)に足す
# @within
#   function test:aspect/need/add_loop
#   function test:magic/table/cost/one
#   function test:research/eval/aspects

execute unless data storage test: aspect_work.q[0] run return 0
function test:aspect/need/add with storage test: aspect_work.q[0]
data remove storage test: aspect_work.q[0]
function test:aspect/need/add_loop
