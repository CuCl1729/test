#> test:aspect/ui/found/loop
# @context プレイヤー(please 実行済み)
# @within
#   function test:aspect/ui/found
#   function test:aspect/ui/found/loop

execute unless data storage test: aspect_work.fq[0] run return 0
data modify storage test: aspect_work.v set from storage test: aspect_work.fq[0]
data remove storage test: aspect_work.fq[0]
execute if data storage test: aspect_work.v.mix run function test:aspect/ui/found/one with storage test: aspect_work.v
function test:aspect/ui/found/loop
