#> test:debug/menu/machine_line
# 「[名前] [エッグ] [足元に設置]」の1行を出す
# @context メニューを開いたプレイヤー
# @input
#   macro {id}
#       機械の種類
# @within function test:debug/menu/machine_loop

$data modify storage test: debug_work.machine_arg.name set from storage test: asset.machine.$(id).name
function test:debug/menu/machine_button with storage test: debug_work.machine_arg
