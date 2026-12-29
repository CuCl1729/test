#> test:aspect/break/sum_loop
# aspect_work.q(1個から取れる相)× #asp_count を、合計(#asp_gain test.aspect.<id>)に足す
# @within
#   function test:aspect/break/one
#   function test:aspect/break/sum_loop

execute unless data storage test: aspect_work.q[0] run return 0
function test:aspect/break/sum with storage test: aspect_work.q[0]
data remove storage test: aspect_work.q[0]
function test:aspect/break/sum_loop
