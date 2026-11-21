#> test:craft/custom/build_result
# @input
#   macro {kind, id, count}
# @within function test:craft/custom/make
$function test:craft/custom/out/$(kind) {id:"$(id)"}
$data modify storage test: loot.item.count set value $(count)
