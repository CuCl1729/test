#> test:magic/table/open
# 魔法台の Dialog を開く。本文は直前の操作の結果、できる魔法の見本(ポインタを重ねると説明)、並べた要素、作れるか。
# ボタンは「作成する」(作れるときだけ)・「外す」「全て消去」(要素があるときだけ)と、覚えた要素(押すと末尾に足す)
# @context プレイヤー(魔法台の interaction を右クリックした人、またはこの画面のボタンを押した人)
# @within
#   function test:gather/interact
#   function test:magic/table/add
#   function test:magic/table/clear
#   function test:magic/table/craft
#   function test:magic/table/drop_list

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
function test:magic/table/load

function test:ui/dialog/begin {title:"魔法台"}
data modify storage test: ui_work.dlg.columns set value 3
data modify storage test: ui_work.dlg.body set value []
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body[-1].contents set from storage test: ui_work.notice
data remove storage test: ui_work.notice
execute if data storage test: magic_table.build[0] run function test:magic/table/preview
function test:magic/table/line

execute if score #mt_ok test.temporary matches 1 run function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/craft"}
execute if score #mt_ok test.temporary matches 1 run data modify storage test: ui_work.dlg.actions[-1].label set value {text:"作成する",color:"green"}
execute if data storage test: magic_table.build[0] run function test:ui/dialog/btn {label:"外す",cmd:"function test:magic/table/drop_list"}
execute if data storage test: magic_table.build[0] run function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/clear"}
execute if data storage test: magic_table.build[0] run data modify storage test: ui_work.dlg.actions[-1].label set value {text:"全て消去",color:"red"}

data modify storage test: magic_table.els set from storage test: asset.magic.types
data modify storage test: magic_table.els append from storage test: asset.magic.effects[]
function test:magic/table/el_loop
return run function test:ui/dialog/show
