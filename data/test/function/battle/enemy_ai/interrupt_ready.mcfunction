#> test:battle/enemy_ai/interrupt_ready
# enemy_ai_work.dispatch_entry が今使えるか。HP% が hp_below 未満で、この敵がまだ使っていなければ使ったことにして 1
# @context 手番の敵
# @within function test:battle/enemy_ai/interrupt_loop

scoreboard players set #hp_below test.buff.work 101
execute store result score #hp_below test.buff.work run data get storage test: enemy_ai_work.dispatch_entry.hp_below
execute if score #hp_percent test.buff.work >= #hp_below test.buff.work run return fail
data modify storage test: enemy_ai_work.used set value {id:""}
data modify storage test: enemy_ai_work.used.id set from storage test: enemy_ai_work.dispatch_entry.id
return run function test:battle/enemy_ai/interrupt_mark with storage test: enemy_ai_work.used
