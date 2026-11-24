#> test:spawn/remove_pick
# @input
#   macro {id}
# @within function test:spawn/remove_loop
$data modify storage test: spawn_work.p set from storage test: spawn_world.point.$(id)
$data modify storage test: spawn_work.p.id set value "$(id)"
