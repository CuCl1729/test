#> test:battle/enemy_ai/interrupt_loop
# @context 手番の敵
# @within
#   function test:battle/enemy_ai/interrupt
#   function test:battle/enemy_ai/interrupt_loop

execute unless data storage test: enemy_ai_work.gimmick_queue[0] run return fail
data modify storage test: enemy_ai_work.dispatch_entry set from storage test: enemy_ai_work.gimmick_queue[0]
data remove storage test: enemy_ai_work.gimmick_queue[0]
execute if function test:battle/enemy_ai/interrupt_ready run return run function test:battle/enemy_ai/interrupt_go
return run function test:battle/enemy_ai/interrupt_loop
