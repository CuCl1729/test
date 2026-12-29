#> test:aspect/ui/bulk/do
# @context プレイヤー
# @input
#   macro {id, n}
#       混ぜてできる相と数
# @within function test:aspect/ui/bulk/btn

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
$data modify storage test: aspect_work.m set value {id:"$(id)",n:$(n)}
$data modify storage test: aspect_work.m.a set from storage test: asset.aspects[{id:"$(id)"}].mix[0]
$data modify storage test: aspect_work.m.b set from storage test: asset.aspects[{id:"$(id)"}].mix[1]
function test:aspect/mix/make with storage test: aspect_work.m
$return run function test:aspect/ui/bulk {id:"$(id)"}
