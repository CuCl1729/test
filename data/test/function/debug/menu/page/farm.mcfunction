#> test:debug/menu/page/farm
# デバッグメニューの「農耕」の Dialog(目次は test:debug/menu)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu

data modify storage test: debug_work.dlg set value {title:"農耕",actions:[]}
data modify storage test: debug_work.cmds set value []
function test:debug/menu/btn {label:"魔法の種全種",cmd:"function test:debug/give_magic_seeds"}
function test:debug/menu/btn {label:"普通の種",cmd:"function test:debug/give_crop_seeds"}
function test:debug/menu/btn {label:"エッセンス全種",cmd:"function test:debug/give_essences"}
function test:debug/menu/btn {label:"近くの魔法作物",cmd:"function test:debug/farm_status"}
function test:debug/menu/btn {label:"近くを育ちきらせる",cmd:"function test:debug/farm_mature"}
return run function test:debug/menu/show
