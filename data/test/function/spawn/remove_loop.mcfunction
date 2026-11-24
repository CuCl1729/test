#> test:spawn/remove_loop
# @within
#   function test:spawn/remove_loop
#   function test:spawn/remove_near
execute unless data storage test: spawn_work.q[0] run return 0
data modify storage test: spawn_work.p set value {}
function test:spawn/remove_pick with storage test: spawn_work.q[0]
execute if function test:spawn/remove_here run return 1
data remove storage test: spawn_work.q[0]
return run function test:spawn/remove_loop
