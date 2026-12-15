#> test:debug/menu/page/watch
# デバッグメニューの「監視(サイドバー)」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @input
#   macro {name, objective}
# @within
#   function test:debug/menu
#   function test:debug/menu/done

data modify storage test: debug_work.dlg set value {title:"監視(サイドバー)",actions:[],inputs:[{type:"minecraft:text",key:"name",label:"名前",initial:"#damage",max_length:40},{type:"minecraft:text",key:"objective",label:"スコア",initial:"test.physics_damage.lo",max_length:60}]}
data modify storage test: debug_work.cmds set value []
data modify storage test: debug_work.dlg.actions append value {label:"追加",action:{type:"dynamic/run_command",template:'/function test:debug/watch/add {name:"$(name)",objective:"$(objective)"}'}}
function test:debug/menu/btn {label:"全部消す",cmd:"function test:debug/watch/clear"}
data modify storage test: debug_work.watch_queue set value []
data modify storage test: debug_work.watch_queue set from storage test: debug.watch
function test:debug/menu/watch_loop
return run function test:debug/menu/show
