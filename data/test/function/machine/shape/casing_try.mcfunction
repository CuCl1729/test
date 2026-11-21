#> test:machine/shape/casing_try
# 実行位置 = 筐体のブロック。
# そのブロックなら machine_work.casing / casing_def にする
# @input
#   macro {id}
#       筐体の種類
# @within function test:machine/shape/casing_find_loop

$data modify storage test: machine_work.casing_try set from storage test: asset.casing.$(id)
$data modify storage test: machine_work.casing_try.id set value "$(id)"
function test:machine/shape/casing_match with storage test: machine_work.casing_try
