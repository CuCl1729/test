#> test:magic/table/clear
# 並べた要素を全部消して画面を開き直す
# @context プレイヤー
# @within function test:magic/table/open

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build set value []
return run function test:magic/table/open
