#> test:aspect/need/check/loop
# @context 払うプレイヤー
# @within
#   function test:aspect/need/check
#   function test:aspect/need/check/loop

execute unless data storage test: aspect_work.pq[0] run return 0
data modify storage test: aspect_work.c set from storage test: aspect_work.pq[0]
data remove storage test: aspect_work.pq[0]
function test:aspect/need/check/one with storage test: aspect_work.c
function test:aspect/need/check/loop
