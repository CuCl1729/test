#> test:aspect/start/loop
# aspect_work.q(asset.aspects のコピー)の先頭から、量を初めの数にする
# @context プレイヤー
# @within
#   function test:aspect/start
#   function test:aspect/start/loop

execute unless data storage test: aspect_work.q[0] run return 0
function test:aspect/start/one with storage test: aspect_work.q[0]
data remove storage test: aspect_work.q[0]
function test:aspect/start/loop
