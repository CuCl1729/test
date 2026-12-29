#> test:aspect/ui/amounts/loop
# @context プレイヤー(please 実行済み)
# @within
#   function test:aspect/ui/amounts
#   function test:aspect/ui/amounts/loop

execute unless data storage test: aspect_work.vq[0] run return 0
data modify storage test: aspect_work.v set from storage test: aspect_work.vq[0]
data remove storage test: aspect_work.vq[0]
execute store result score #asp_vis test.temporary run function test:aspect/ui/visible with storage test: aspect_work.v
execute if score #asp_vis test.temporary matches 1 run function test:aspect/ui/amounts/line with storage test: aspect_work.v
function test:aspect/ui/amounts/loop
