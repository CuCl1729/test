#> test:debug/aspect_add/loop
# debug_work.kt(asset.aspects のコピー)を1つずつ +10 する
# @context プレイヤー
# @within
#   function test:debug/aspect_add
#   function test:debug/aspect_add/loop

execute unless data storage test: debug_work.kt[0] run return 0
data modify storage test: debug_work.kt[0].n set value 10
function test:aspect/add with storage test: debug_work.kt[0]
data remove storage test: debug_work.kt[0]
function test:debug/aspect_add/loop
