#> test:spawn/point
# @input
#   macro {id}
#       湧き場所(s<n>)
# @within function test:spawn/loop
$execute unless data storage test: spawn_world.point.$(id) run return 0
$data modify storage test: spawn_work.p set from storage test: spawn_world.point.$(id)
$data modify storage test: spawn_work.p.id set value "$(id)"
data modify storage test: spawn_work.p.dim set value "action"
function test:spawn/check with storage test: spawn_work.p
data modify storage test: spawn_work.p.dim set value "turn"
function test:spawn/check with storage test: spawn_work.p
