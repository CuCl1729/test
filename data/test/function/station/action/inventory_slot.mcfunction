#> test:station/action/inventory_slot
# @input
#   macro {slot}
# @within function test:station/action/inventory
$data modify storage test: station_action.dest set value "container.$(slot)"
function test:station/action/fire with storage test: station_action
