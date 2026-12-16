#> test:boss/bar_gc_loop
# storage test: boss_work.gc を先頭から1つずつ確かめる
# @context 任意
# @within
#   function test:boss/bar_gc
#   function test:boss/bar_gc_loop

execute unless data storage test: boss_work.gc[0] run return 0
function test:boss/bar_gc_one with storage test: boss_work.gc[0]
data remove storage test: boss_work.gc[0]
function test:boss/bar_gc_loop
