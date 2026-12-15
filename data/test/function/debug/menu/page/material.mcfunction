#> test:debug/menu/page/material
# デバッグメニューの素材の Dialog。個数を決め、素材のボタンを押すとその素材を出す(押しても閉じない)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu/page/item

data modify storage test: debug_work.dlg set value {title:"素材",actions:[],columns:3,after_action:"none",inputs:[{type:"minecraft:number_range",key:"count",label:"個数",start:1,end:64,step:1,initial:1}],back:{label:"戻る",cmd:"function test:debug/menu/page/item"}}
data modify storage test: debug_work.cmds set value []
data modify storage test: debug_work.material_queue set from storage test: asset.material_ids
function test:debug/menu/material_loop
return run function test:debug/menu/show
