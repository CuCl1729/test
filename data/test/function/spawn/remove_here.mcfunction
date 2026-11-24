#> test:spawn/remove_here
# spawn_work.p が3ブロック以内なら消して 1
# @context プレイヤー
# @within function test:spawn/remove_loop
execute unless data storage test: spawn_work.p.n run return 0
return run function test:spawn/remove_if with storage test: spawn_work.p
