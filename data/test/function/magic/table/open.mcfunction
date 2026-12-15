#> test:magic/table/open
# 魔法台の Dialog を開く。本文は直前の操作の結果、できる魔法の見本(ポインタを重ねると説明)、並べた要素、作れるか。
# ボタンは「作成する」「外す」「全て消去」(使えないときは暗い色)、絞り込み(すべてと種類)、覚えた要素(種類の順。押すと末尾に足す)
# @context プレイヤー(魔法台の interaction を右クリックした人、またはこの画面のボタンを押した人)
# @within
#   function test:gather/interact
#   function test:magic/table/add
#   function test:magic/table/clear
#   function test:magic/table/craft
#   function test:magic/table/drop_list
#   function test:magic/table/filter

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
function test:magic/table/load
data remove storage test: magic_table.filter
data modify storage test: magic_table.filter set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.filter

function test:ui/dialog/begin {title:"魔法台"}
data modify storage test: ui_work.dlg.columns set value 4
data modify storage test: ui_work.dlg.body set value []
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body[-1].contents set from storage test: ui_work.notice
data remove storage test: ui_work.notice
execute if data storage test: magic_table.build[0] run function test:magic/table/preview
function test:magic/table/line

# 1行目: 作成する・外す・全て消去(押しても何も起きないときは暗い色)と、絞り込みの「すべて」
function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/craft"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"作成する",color:"dark_gray"}
execute if score #mt_ok test.temporary matches 1 run data modify storage test: ui_work.dlg.actions[-1].label.color set value "green"
function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/drop_list"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"外す",color:"dark_gray"}
execute if data storage test: magic_table.build[0] run data modify storage test: ui_work.dlg.actions[-1].label.color set value "white"
function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/clear"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"全て消去",color:"dark_gray"}
execute if data storage test: magic_table.build[0] run data modify storage test: ui_work.dlg.actions[-1].label.color set value "red"
function test:ui/dialog/btn {label:"",cmd:"function test:magic/table/filter {k:\"\"}"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"すべて",color:"white"}
execute unless data storage test: magic_table.filter run data modify storage test: ui_work.dlg.actions[-1].label.color set value "yellow"
data modify storage test: ui_work.dlg.actions[-1].tooltip set value "絞り込みをやめる"

# 2行目: 種類ごとの絞り込み。3行目から: 覚えた要素
data modify storage test: magic_table.kq set from storage test: asset.magic.kinds
function test:magic/table/kind_loop
data modify storage test: magic_table.kq set from storage test: asset.magic.kinds
function test:magic/table/el_kinds
data modify storage test: ui_work.dlg.actions[].width set value 110
return run function test:ui/dialog/show
