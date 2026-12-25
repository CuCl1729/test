#> test:magic/table/drop/list
# 並べた要素を1つずつ外す Dialog。ボタンは「× <要素>」(並べた順)、閉じるボタンは「戻る」(test:magic/table/open)。要素が無ければ魔法台の画面を開く
# @context プレイヤー
# @within
#   function test:magic/table/drop/do
#   function test:magic/table/open

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build[0] run return run function test:magic/table/open
function test:ui/dialog/begin {title:"外す要素"}
data modify storage test: ui_work.dlg.columns set value 4
data modify storage test: magic_table.q set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build
data modify storage test: magic_table.d set value {i:0}
function test:magic/table/drop/loop
data modify storage test: ui_work.dlg.actions[].width set value 110
data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:magic/table/open"}
return run function test:ui/dialog/show
