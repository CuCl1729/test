#> test:aspect/need/pay/loop
# @context 払うプレイヤー
# @within
#   function test:aspect/need/pay
#   function test:aspect/need/pay/loop

execute unless data storage test: aspect_work.pq[0] run return 0
function test:aspect/need/pay/one with storage test: aspect_work.pq[0]
data remove storage test: aspect_work.pq[0]
function test:aspect/need/pay/loop
