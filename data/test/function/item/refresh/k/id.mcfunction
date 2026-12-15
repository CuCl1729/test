#> test:item/refresh/k/id
# custom_data.test.<path> を id にして、カスタムクラフターの作る関数 craft/custom/out/<out> で storage test: loot.item に作り直す。作れたら 1
# @input
#   macro {out, path}
#       出るものの種類と、id の入っている custom_data.test の中の場所
# @within function test:item/refresh/kind

data modify storage test: item_ref.a set value {}
$data modify storage test: item_ref.a.id set from storage test: item_ref.d.test.$(path)
$function test:craft/custom/out/$(out) with storage test: item_ref.a
return run execute if data storage test: loot.item.id
