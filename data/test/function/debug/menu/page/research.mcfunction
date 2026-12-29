#> test:debug/menu/page/research
# デバッグメニューの「研究」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"研究",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn {label:"観測鏡",cmd:"function test:debug/give_scanner"}
function test:debug/menu/btn {label:"相+10",cmd:"function test:debug/aspect_add"}
function test:debug/menu/btn {label:"調べ済みと相",cmd:"function test:debug/research_show"}
function test:debug/menu/btn {label:"全部研究する",cmd:"function test:debug/research_all"}
function test:debug/menu/btn/tip {label:"研究を全部消す",cmd:"function test:debug/research_reset",tip:"相・調べ済みも"}
return run function test:debug/menu/show
