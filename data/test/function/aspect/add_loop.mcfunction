#> test:aspect/add_loop
# storage test: aspect_work.q([{id, n}])の相を全部足す
# @context 相を得るプレイヤー
# @within
#   function test:aspect/add_loop
#   function test:research/scan/complete

execute unless data storage test: aspect_work.q[0] run return 0
function test:aspect/add with storage test: aspect_work.q[0]
data remove storage test: aspect_work.q[0]
function test:aspect/add_loop
