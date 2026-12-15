#> test:debug/menu/page/item
# デバッグメニューの「アイテム」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu
#   function test:debug/menu/done
#   function test:debug/menu/page/material

data modify storage test: debug_work.dlg set value {title:"アイテム",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn_tip {label:"素材を選んで出す",cmd:"function test:debug/menu/page/material",tip:"個数を決めて1種類ずつ"}
function test:debug/menu/btn_tip {label:"素材全種",cmd:"function test:debug/give_materials",tip:"工房の材料・触媒・特殊素材・型紙"}
function test:debug/menu/btn {label:"ルーン全種",cmd:"function test:debug/give_runes"}
function test:debug/menu/btn_tip {label:"消耗品全種×16",cmd:"function test:debug/give_consumables",tip:"強化台の付与モードで装備の枠に入れる"}
function test:debug/menu/btn_tip {label:"今すぐ作り直す",cmd:"function test:debug/item_refresh",tip:"持ち物とエンダーチェストを、版にかかわらず今の形にする"}
function test:debug/menu/btn_tip {label:"手に持ったアイテムの版",cmd:"function test:debug/item_ver",tip:"今の版と比べる"}
return run function test:debug/menu/show
