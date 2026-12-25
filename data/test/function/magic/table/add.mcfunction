#> test:magic/table/add
# 要素を末尾に足して画面を開き直す(27個まで)
# @context プレイヤー
# @input
#   macro {id}
#       要素id
# @within function test:magic/table/elements/btn

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build set value []
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build[26] run data modify storage test: ui_work.notice set value {text:"これ以上追加できません",color:"red"}
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build[26] run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build append value "$(id)"
return run function test:magic/table/open
