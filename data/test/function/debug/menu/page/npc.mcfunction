#> test:debug/menu/page/npc
# デバッグメニューの「NPC・クエスト」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"NPC・クエスト",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn_tip {label:"NPCの一覧",cmd:"function test:debug/npc_list",tip:"押すと移動"}
function test:debug/menu/btn {label:"クエストの状態",cmd:"function test:debug/quest_list"}
function test:debug/menu/btn_tip {label:"フラグ",cmd:"function test:debug/flags",tip:"/trigger test.quest で一覧"}
function test:debug/menu/btn {label:"口座+100G",cmd:"function test:debug/money_add"}
function test:debug/menu/btn {label:"コイン123G",cmd:"function test:debug/money_coins"}
return run function test:debug/menu/show
