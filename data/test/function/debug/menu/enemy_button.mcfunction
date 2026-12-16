#> test:debug/menu/enemy_button
# 「<id> 召喚」(今いる次元のすぐ横に召喚)と「<id> エッグ」を、レベルの欄の値で出すボタンにする
# @input
#   macro {id}
#       敵のid
# @within function test:debug/menu/enemy_loop

# $(level) は押したときにレベルの欄で埋まるので、マクロでない行で置く
data modify storage test: debug_work.ib set value {fn:"test:debug/spawn_enemy_id",input:"level",ph:"$(level)",args:{}}
$data modify storage test: debug_work.ib.args.id set value "$(id)"
$data modify storage test: debug_work.ib.label set value "$(id) 召喚"
function test:debug/menu/btn_in
data modify storage test: debug_work.ib set value {fn:"test:spawn/egg/give",input:"level",ph:"$(level)",args:{}}
$data modify storage test: debug_work.ib.args.id set value "$(id)"
$data modify storage test: debug_work.ib.label set value "$(id) エッグ"
function test:debug/menu/btn_in
