#> test:magic/table/filter/do
# 要素のボタンを1つの種類に絞り込み(k が空なら絞り込みをやめ)、画面を開き直す
# @context プレイヤー
# @input
#   macro {k}
#       種類の id(asset.magic.kinds)。空ならすべて
# @within
#   function test:magic/table/filter/kind_btn
#   function test:magic/table/filter/list

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.filter set value "$(k)"
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table{filter:""} run data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.filter
return run function test:magic/table/open
