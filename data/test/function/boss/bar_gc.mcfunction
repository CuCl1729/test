#> test:boss/bar_gc
# 持ち主のボスがいなくなった(倒された・消された・読み込まれていない)ボスバーを消す。毎秒
# @context 任意
# @within function test:tick

data modify storage test: boss_work.gc set from storage test: boss_world.bars
data modify storage test: boss_world.bars set value []
function test:boss/bar_gc_loop
