#> test:enchant/compute_one
# その種類の関数(enchant/kind/<種類>)を、行の params で呼ぶ(#en_lv = レベル)
# @input
#   macro {id, lv}
#       1件のエンチャント
# @within function test:enchant/compute_loop
$execute unless data storage test: asset.enchant.$(id) run return 0
$scoreboard players set #en_lv test.temporary $(lv)
$data modify storage test: ench_work.cdef set from storage test: asset.enchant.$(id)
function test:enchant/compute_kind with storage test: ench_work.cdef
