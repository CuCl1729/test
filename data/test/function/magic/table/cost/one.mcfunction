#> test:magic/table/cost/one
# @input
#   macro {id}
#       要素id
# @within function test:magic/table/cost/loop

data modify storage test: aspect_work.q set value []
$data modify storage test: aspect_work.q set from storage test: asset.magic.aspect.$(id).need
function test:aspect/need/add_loop
