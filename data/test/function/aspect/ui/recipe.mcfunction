#> test:aspect/ui/recipe
# aspect_work.v(混ぜてできる相の定義)の混ぜ方「火 ＋ 木」を aspect_work.r に置く
# @within
#   function test:aspect/ui/bulk
#   function test:aspect/ui/found/one

data modify storage test: aspect_work.ra set value {}
data modify storage test: aspect_work.ra.a set from storage test: aspect_work.v.mix[0]
data modify storage test: aspect_work.ra.b set from storage test: aspect_work.v.mix[1]
function test:aspect/ui/recipe/text with storage test: aspect_work.ra
