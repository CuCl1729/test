#> test:debug/menu/station_line
# 「[名前]」(押すと足元に設置)の1行を出す
# @context メニューを開いたプレイヤー
# @input
#   macro {id}
#       ステーションの種類
# @within function test:debug/menu/station_loop

$data modify storage test: debug_work.station_arg.name set from storage test: asset.station.$(id).name
$data modify storage test: debug_work.station_arg.color set from storage test: asset.station.$(id).color
function test:debug/menu/station_button with storage test: debug_work.station_arg
