#> test:spawn/egg/taken_at
# @input
#   macro {x, y, z}
# @within function test:spawn/egg/taken
$execute if data storage test: spawn_world.at."$(x)_$(y)_$(z)" run return 1
return 0
