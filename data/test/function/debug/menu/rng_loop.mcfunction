#> test:debug/menu/rng_loop
# storage test: debug_work.rng_queue(init/asset/debug/rng の宣言のコピー)の抽選ごとに、乱数の Dialog へボタンを足す
# @context メニューを開いたプレイヤー
# @within
#   function test:debug/menu/page/rng
#   function test:debug/menu/rng_loop

execute unless data storage test: debug_work.rng_queue[0] run return 0

function test:debug/menu/rng_line with storage test: debug_work.rng_queue[0]

data remove storage test: debug_work.rng_queue[0]
function test:debug/menu/rng_loop
