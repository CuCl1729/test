#> test:aspect/break/gain_loop
# 合計(#asp_gain)を、aspect_work.q(asset.aspects のコピー)の順に足し、「火+2」を aspect_work.text に並べる
# @context 押したプレイヤー
# @within
#   function test:aspect/break/craft
#   function test:aspect/break/gain_loop

execute unless data storage test: aspect_work.q[0] run return 0
data modify storage test: aspect_work.g set from storage test: aspect_work.q[0]
data remove storage test: aspect_work.q[0]
function test:aspect/break/gain with storage test: aspect_work.g
function test:aspect/break/gain_loop
