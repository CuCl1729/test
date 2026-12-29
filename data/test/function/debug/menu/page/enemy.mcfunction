#> test:debug/menu/page/enemy
# デバッグメニューの「敵」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"敵",actions:[],columns:2,inputs:[{type:"minecraft:number_range",key:"level",label:"レベル",start:1,end:100,step:1,initial:1}]}
data modify storage test: debug_work.cmds set value []
data modify storage test: debug_work.enemy_queue set from storage test: asset.enemy_ids
function test:debug/menu/enemy_loop
data modify storage test: debug_work.altar_queue set from storage test: asset.altar_ids
function test:debug/menu/altar_loop
# 召喚とエッグを2列で並べるので、これは最後に置く
function test:debug/menu/btn/tip {label:"近くの湧き場所を消す",cmd:"function test:debug/remove_spawn",tip:"エッグは両マップに置く"}
return run function test:debug/menu/show
