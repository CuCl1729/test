#> test:aspect/need/check
# 要る相(#asp_need)が足りるかを #asp_ok test.temporary(1 / 0)に入れ、「火 3/10」の行を aspect_work.lines に、足りない最初のものを aspect_work.missing に置く。
# クリエイティブの人は払わないので、いつも足りる
# @context 払うプレイヤー
# @within
#   function test:magic/table/cost
#   function test:research/eval/aspects

scoreboard players set #asp_ok test.temporary 1
data modify storage test: aspect_work.lines set value []
data modify storage test: aspect_work.missing set value ""
data modify storage test: aspect_work.pq set from storage test: aspect_work.cq
function test:aspect/need/check/loop
