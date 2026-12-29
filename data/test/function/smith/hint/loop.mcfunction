#> test:smith/hint/loop
# 改造で付いた素材が特殊合成の「必要な改造」で、この武器がその組の片方なら、ヒントを出す
# @context 鍛冶台のマーカー(at 樽)
# @within
#   function test:smith/hint/loop
#   function test:smith/modify

execute unless data storage test: smith.fq[0] run return 0
data modify storage test: smith.f set from storage test: smith.fq[0]
data remove storage test: smith.fq[0]
function test:smith/hint/one with storage test: smith.f
function test:smith/hint/loop
