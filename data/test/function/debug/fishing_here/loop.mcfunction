#> test:debug/fishing_here/loop
# 実行位置 = プレイヤー。debug_work.fish_queue(asset.fishing_spots のコピー)を1行ずつ見る
# @within
#   function test:debug/fishing_here
#   function test:debug/fishing_here/loop

execute unless data storage test: debug_work.fish_queue[0] run return 0
function test:debug/fishing_here/line with storage test: debug_work.fish_queue[0]
data remove storage test: debug_work.fish_queue[0]
function test:debug/fishing_here/loop
