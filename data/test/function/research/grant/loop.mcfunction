#> test:research/grant/loop
# research_work.uq(解放 [{kind, id, path}])を1件ずつ記録する
# @within
#   function test:research/grant
#   function test:research/grant/loop

execute unless data storage test: research_work.uq[0] run return 0
function test:research/grant/one with storage test: research_work.uq[0]
data remove storage test: research_work.uq[0]
function test:research/grant/loop
