#> test:enchant/compute_kind
# @input
#   macro {kind}
#       種類(シートの生成時に enchant/kind/ にあると確かめてある)
# @within function test:enchant/compute_one
$function test:enchant/kind/$(kind) with storage test: ench_work.cdef.params
