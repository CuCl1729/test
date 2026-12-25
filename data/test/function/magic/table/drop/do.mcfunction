#> test:magic/table/drop/do
# 並べた要素の i 番目(0から)を外し、外す画面を開き直す
# @context プレイヤー
# @input
#   macro {i}
#       並べた位置
# @within function test:magic/table/drop/btn

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build[$(i)]
return run function test:magic/table/drop/list
