#> test:debug/menu/page/factory
# デバッグメニューの「工場」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @input
#   macro {n}
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"工場",actions:[],inputs:[{type:"minecraft:number_range",key:"n",label:"区画の番号",start:1,end:100,step:1,initial:1}]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn {label:"工場の鍵",cmd:"function test:debug/give_factory_key"}
function test:debug/menu/btn_tip {label:"区画へ / 戻る",cmd:"function test:factory/use",tip:"鍵と同じ動き"}
function test:debug/menu/btn {label:"区画の情報",cmd:"function test:debug/factory_info"}
data modify storage test: debug_work.ib set value {label:"番号の区画へ移る",fn:"test:debug/factory_goto",input:"n",ph:"$(n)",args:{}}
function test:debug/menu/btn_in
data modify storage test: debug_work.dlg.actions[-1].tooltip set value "クリエイティブ向け"
return run function test:debug/menu/show
