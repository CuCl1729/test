#> test:debug/menu
# デバッグメニューの目次の Dialog を開く。欄ごとのページ(test:debug/menu/page/<欄>)へのボタンを並べる
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu/done
#   function test:debug/menu/exit

data modify storage test: debug_work.dlg set value {title:{text:"デバッグメニュー",color:"gold"},columns:3,actions:[],exit_action:{label:"閉じる"}}
data modify storage test: debug_work.cmds set value []
execute if score #debug test.debug.enabled matches 1 run function test:debug/menu/btn {label:"サイドバー: ON",cmd:"function test:debug/menu/set_sidebar {value:0}"}
execute unless score #debug test.debug.enabled matches 1 run function test:debug/menu/btn {label:"サイドバー: OFF",cmd:"function test:debug/menu/set_sidebar {value:1}"}
function test:debug/menu/btn {label:"ログ",cmd:"function test:debug/menu/page/log"}
function test:debug/menu/btn {label:"乱数",cmd:"function test:debug/menu/page/rng"}
function test:debug/menu/btn {label:"状態の表示",cmd:"function test:debug/menu/page/state"}
function test:debug/menu/btn {label:"アイテム",cmd:"function test:debug/menu/page/item"}
function test:debug/menu/btn {label:"監視",cmd:"function test:debug/menu/page/watch"}
function test:debug/menu/btn {label:"採掘",cmd:"function test:debug/menu/page/mine"}
function test:debug/menu/btn {label:"採取",cmd:"function test:debug/menu/page/gather"}
function test:debug/menu/btn {label:"農耕",cmd:"function test:debug/menu/page/farm"}
function test:debug/menu/btn {label:"研究",cmd:"function test:debug/menu/page/research"}
function test:debug/menu/btn {label:"工場",cmd:"function test:debug/menu/page/factory"}
function test:debug/menu/btn {label:"機械",cmd:"function test:debug/menu/page/machine"}
function test:debug/menu/btn {label:"敵",cmd:"function test:debug/menu/page/enemy"}
function test:debug/menu/btn {label:"ステーション",cmd:"function test:debug/menu/page/station"}
function test:debug/menu/btn {label:"NPC・クエスト",cmd:"function test:debug/menu/page/npc"}
function test:debug/menu/btn {label:"魔法",cmd:"function test:debug/menu/page/magic"}
return run function test:debug/menu/show
