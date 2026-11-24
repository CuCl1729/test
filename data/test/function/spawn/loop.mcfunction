#> test:spawn/loop
# @within
#   function test:spawn/loop
#   function test:spawn/tick_second
execute unless data storage test: spawn_work.q[0] run return 0
function test:spawn/point with storage test: spawn_work.q[0]
data remove storage test: spawn_work.q[0]
function test:spawn/loop
