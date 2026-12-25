#> test:research/knowledge/add_loop
# research_work.kq([{el, n}])を1件ずつ、oh_my_dat が指すプレイヤーの知識に足す
# @within
#   function test:research/knowledge/add_loop
#   function test:research/scan/complete

execute unless data storage test: research_work.kq[0] run return 0
function test:research/knowledge/add with storage test: research_work.kq[0]
data remove storage test: research_work.kq[0]
function test:research/knowledge/add_loop
