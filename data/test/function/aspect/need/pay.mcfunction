#> test:aspect/need/pay
# 要る相(#asp_need)を払う。test:aspect/need/check が #asp_ok = 1 にした直後に呼ぶ(aspect_work.cq も同じもの)。クリエイティブの人は払わない
# @context 払うプレイヤー
# @within
#   function test:magic/table/craft
#   function test:research/try

execute if entity @s[gamemode=creative] run return 0
data modify storage test: aspect_work.pq set from storage test: aspect_work.cq
function test:aspect/need/pay/loop
